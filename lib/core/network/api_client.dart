import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// Devolve o token de acesso da sessão atual, ou `null` sem sessão.
typedef AccessTokenSource = String? Function();

/// Cliente HTTP fino sobre o contrato `tonis-crm-api/api/openapi.yaml`.
///
/// Converte problem+json em [ApiProblem] e falhas de rede em [NetworkFailure]. Nunca
/// registra corpo de requisição ou resposta (podem conter dados pessoais) nem o token.
class ApiClient {
  ApiClient({
    required this.baseUrl,
    required http.Client httpClient,
    AccessTokenSource? accessToken,
    this.timeout = const Duration(seconds: 15),
  }) : _http = httpClient,
       _accessToken = accessToken ?? _noToken;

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

  /// POST/PATCH/DELETE. Devolve o objeto JSON da resposta, ou `null` em 204.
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

  Future<Object?> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, dynamic>? body,
    String? idempotencyKey,
  }) async {
    final uri = baseUrl.replace(
      path: _join(baseUrl.path, path),
      queryParameters: (query == null || query.isEmpty) ? null : query,
    );
    final request = http.Request(method, uri)
      ..headers['Accept'] = 'application/json';
    final token = _accessToken();
    if (token != null) request.headers['Authorization'] = 'Bearer $token';
    if (idempotencyKey != null) {
      request.headers['Idempotency-Key'] = idempotencyKey;
    }
    if (body != null) {
      request
        ..headers['Content-Type'] = 'application/json'
        ..bodyBytes = utf8.encode(jsonEncode(body));
    }
    final http.Response response;
    try {
      response = await http.Response.fromStream(
        await _http.send(request).timeout(timeout),
      ).timeout(timeout);
    } on TimeoutException {
      throw const NetworkFailure('timeout');
    } on http.ClientException {
      throw const NetworkFailure('connection');
    }
    return _decode(response);
  }

  Object? _decode(http.Response response) {
    final status = response.statusCode;
    if (status == 204) return null;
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
