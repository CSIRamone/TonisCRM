import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tonis_crm/core/auth/auth_repository.dart';
import 'package:tonis_crm/core/auth/refresh_token_store.dart';
import 'package:tonis_crm/core/network/api_client.dart';

/// JWT só para leitura do `sub` (a assinatura não é conferida no app).
String fakeJwt(String sub) {
  String part(Object o) =>
      base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
  return '${part({'alg': 'ES256'})}.${part({'sub': sub})}.sig';
}

http.Response jsonResponse(int status, Object body) => http.Response.bytes(
  utf8.encode(jsonEncode(body)),
  status,
  headers: {
    'content-type': status >= 400
        ? 'application/problem+json'
        : 'application/json',
  },
);

http.Response problem(int status, String code) =>
    jsonResponse(status, {'status': status, 'code': code, 'title': code});

final class MemoryRefreshTokenStore implements RefreshTokenStore {
  MemoryRefreshTokenStore([this.token]);

  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String? token) async => this.token = token;
}

/// Repositório de login sobre um servidor falso; [requests] guarda "MÉTODO caminho corpo".
AuthRepository fakeAuthRepository(
  Future<http.Response> Function(http.Request req) handler, {
  List<String>? requests,
}) {
  ApiClient client() => ApiClient(
    baseUrl: Uri.parse('http://api.test'),
    httpClient: MockClient((req) {
      requests?.add('${req.method} ${req.url.path} ${req.body}');
      return handler(req);
    }),
  );
  return AuthRepository(client(), client(), client: 'MOBILE');
}
