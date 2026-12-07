import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// Devolve o token de acesso da sessão atual, ou `null` sem sessão.
typedef AccessTokenSource = String? Function();

/// Renova a sessão depois de um 401; `true` se há token novo para repetir a chamada.
typedef SessionRefresher = Future<bool> Function();

/// Cliente HTTP fino sobre o contrato `tonis-crm-api/api/openapi.yaml`.
///
/// Converte problem+json em [ApiProblem] e falhas de rede em [NetworkFailure]. Nunca
/// registra corpo de requisição ou resposta (podem conter dados pessoais) nem o token.
class ApiClient {
  ApiClient({
    required this.baseUrl,
    required http.Client httpClient,
    AccessTokenSource? accessToken,
    this.refreshSession,
    this.defaultHeaders = const {},
    this.timeout = const Duration(seconds: 15),
  }) : _http = httpClient,
       _accessToken = accessToken ?? _noToken;

  /// Chamado uma vez quando uma requisição com token volta 401 (token vencido).
  final SessionRefresher? refreshSession;

  /// Cabeçalhos fixos (ex. `X-Tonis-Client: web` no cliente de login do web).
  final Map<String, String> defaultHeaders;

  final Uri baseUrl;
  final Duration timeout;
  final http.Client _http;
  final AccessTokenSource _accessToken;

  static String? _noToken() => null;

  /// GET que devolve um objeto JSON.
  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? query,
  }) async {
    final body = await _send('GET', path, query: query);
    if (body is! Map<String, dynamic>) throw const UnexpectedResponse(200);
    return body;
  }

  /// GET que devolve uma lista JSON.
  Future<List<dynamic>> getJsonList(
    String path, {
    Map<String, String>? query,
  }) async {
    final body = await _send('GET', path, query: query);
    if (body is! List<dynamic>) throw const UnexpectedResponse(200);
    return body;
  }

  /// GET binário (ex. PDF). Erros seguem o mesmo tratamento das chamadas JSON.
  Future<Uint8List> getBytes(String path, {required String accept}) async {
    final response = await _withRefresh(
      () => _exchange('GET', path, accept: accept),
    );
    if (response.statusCode == 200) return response.bodyBytes;
    _decode(response);
    throw UnexpectedResponse(response.statusCode);
  }

  /// POST/PATCH/DELETE. Devolve o objeto JSON da resposta, ou `null` em 204 (ou 2xx sem corpo).
  ///
  /// [idempotencyKey]: a mesma chave deve ser reenviada ao repetir a mesma operação
  /// (ex. depois de uma falha de rede), para o servidor não executá-la duas vezes.
  Future<Map<String, dynamic>?> send(
    String method,
    String path, {
    Map<String, dynamic>? body,
    String? idempotencyKey,
  }) async {
    final result = await _send(
      method,
      path,
      body: body,
      idempotencyKey: idempotencyKey,
    );
    if (result == null || result is Map<String, dynamic>) {
      return result as Map<String, dynamic>?;
    }
    throw const UnexpectedResponse(200);
  }

  /// Escrita cuja resposta é uma lista JSON (ex. a lista de etapas do funil).
  Future<List<dynamic>> sendForList(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final result = await _send(method, path, body: body);
    if (result is List<dynamic>) return result;
    throw const UnexpectedResponse(200);
  }

  /// POST de texto (ex. CSV de importação). Devolve o objeto JSON da resposta.
  Future<Map<String, dynamic>> sendText(
    String path, {
    required String text,
    required String contentType,
    Map<String, String>? query,
    String? idempotencyKey,
  }) async {
    final result = _decode(
      await _withRefresh(
        () => _exchange(
          'POST',
          path,
          query: query,
          text: text,
          contentType: contentType,
          idempotencyKey: idempotencyKey,
        ),
      ),
    );
    if (result is Map<String, dynamic>) return result;
    throw const UnexpectedResponse(200);
  }

  Future<Object?> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, dynamic>? body,
    String? idempotencyKey,
  }) async => _decode(
    await _withRefresh(
      () => _exchange(
        method,
        path,
        query: query,
        body: body,
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  /// Token vencido: renova a sessão e repete a chamada uma vez (a mesma Idempotency-Key).
  Future<http.Response> _withRefresh(
    Future<http.Response> Function() call,
  ) async {
    final hadToken = _accessToken() != null;
    final response = await call();
    if (response.statusCode != 401 || !hadToken || refreshSession == null) {
      return response;
    }
    // Step-up também é 401, mas com código próprio: não é caso de refresh.
    final body = _tryJson(response);
    if (body is Map<String, dynamic> && body['code'] == 'step-up-required') {
      return response;
    }
    return await refreshSession!() ? call() : response;
  }

  Future<http.Response> _exchange(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, dynamic>? body,
    String? text,
    String? contentType,
    String? idempotencyKey,
    String accept = 'application/json',
  }) async {
    final uri = baseUrl.replace(
      path: _join(baseUrl.path, path),
      queryParameters: (query == null || query.isEmpty) ? null : query,
    );
    final request = http.Request(method, uri)
      ..headers.addAll(defaultHeaders)
      ..headers['Accept'] = accept;
    final token = _accessToken();
    if (token != null) request.headers['Authorization'] = 'Bearer $token';
    if (idempotencyKey != null) {
      request.headers['Idempotency-Key'] = idempotencyKey;
    }
    if (body != null) {
      request
        ..headers['Content-Type'] = 'application/json'
        ..bodyBytes = utf8.encode(jsonEncode(body));
    } else if (text != null) {
      request
        ..headers['Content-Type'] =
            '${contentType ?? 'text/plain'}; charset=utf-8'
        ..bodyBytes = utf8.encode(text);
    }
    try {
      return await http.Response.fromStream(
        await _http.send(request).timeout(timeout),
      ).timeout(timeout);
    } on TimeoutException {
      throw const NetworkFailure('timeout');
    } on http.ClientException {
      throw const NetworkFailure('connection');
    }
  }

  Object? _decode(http.Response response) {
    final status = response.statusCode;
    // 204, ou 2xx sem corpo (ex. 202 do cadastro e do primeiro acesso): sem conteúdo.
    if (status == 204 ||
        (status >= 200 && status < 300 && response.bodyBytes.isEmpty)) {
      return null;
    }
    final contentType = response.headers['content-type'] ?? '';
    final body = _tryJson(response);
    if (status >= 200 && status < 300) {
      if (body == null || !contentType.contains('json')) {
        throw UnexpectedResponse(status);
      }
      return body;
    }
    if (body is Map<String, dynamic> && body['code'] is String) {
      throw ApiProblem(
        status: status,
        code: body['code'] as String,
        title: (body['title'] as String?) ?? '',
        type: body['type'] as String?,
      );
    }
    if (status == 401) {
      // O 401 do resource server vem sem corpo (só WWW-Authenticate).
      throw const ApiProblem(status: 401, code: 'unauthenticated', title: '');
    }
    throw UnexpectedResponse(status);
  }

  static Object? _tryJson(http.Response response) {
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      return decoded is Map<String, dynamic> || decoded is List<dynamic>
          ? decoded
          : null;
    } on FormatException {
      return null;
    }
  }

  static String _join(String base, String path) {
    final b = base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final p = path.startsWith('/') ? path : '/$path';
    return '$b$p';
  }
}
