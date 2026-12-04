import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// Cliente HTTP fino sobre o contrato `tonis-crm-api/api/openapi.yaml`.
///
/// Converte problem+json em [ApiProblem] e falhas de rede em [NetworkFailure]. Nunca
/// registra corpo de requisição ou resposta (podem conter dados pessoais).
class ApiClient {
  ApiClient({
    required this.baseUrl,
    required http.Client httpClient,
    this.timeout = const Duration(seconds: 15),
  }) : _http = httpClient;

  final Uri baseUrl;
  final Duration timeout;
  final http.Client _http;

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = baseUrl.replace(
      path: _join(baseUrl.path, path),
      queryParameters: (query == null || query.isEmpty) ? null : query,
    );
    final http.Response response;
    try {
      response = await _http
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(timeout);
    } on TimeoutException {
      throw const NetworkFailure('timeout');
    } on http.ClientException {
      throw const NetworkFailure('connection');
    }
    return _decode(response);
  }

  Map<String, dynamic> _decode(http.Response response) {
    final contentType = response.headers['content-type'] ?? '';
    final body = _tryJson(response);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (body == null || !contentType.contains('json')) {
        throw UnexpectedResponse(response.statusCode);
      }
      return body;
    }
    if (body != null && body['code'] is String) {
      throw ApiProblem(
        status: response.statusCode,
        code: body['code'] as String,
        title: (body['title'] as String?) ?? '',
        type: body['type'] as String?,
      );
    }
    if (response.statusCode == 401) {
      // O 401 do resource server vem sem corpo (só WWW-Authenticate).
      throw const ApiProblem(status: 401, code: 'unauthenticated', title: '');
    }
    throw UnexpectedResponse(response.statusCode);
  }

  static Map<String, dynamic>? _tryJson(http.Response response) {
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      return decoded is Map<String, dynamic> ? decoded : null;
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
