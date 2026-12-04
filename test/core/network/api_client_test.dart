import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tonis_crm/core/network/api_client.dart';
import 'package:tonis_crm/core/network/api_config.dart';
import 'package:tonis_crm/core/network/api_exception.dart';

http.Response _json(
  int status,
  Object body, {
  String type = 'application/json',
}) => http.Response.bytes(
  utf8.encode(jsonEncode(body)),
  status,
  headers: {'content-type': type},
);

ApiClient _client(
  MockClientHandler handler, {
  String base = 'http://api.test',
}) => ApiClient(
  baseUrl: Uri.parse(base),
  httpClient: MockClient(handler),
  timeout: const Duration(milliseconds: 200),
);

void main() {
  test('monta URL com caminho e query e devolve o JSON', () async {
    late Uri requested;
    final api = _client((req) async {
      requested = req.url;
      expect(req.headers['Accept'], 'application/json');
      return _json(200, {'ok': true, 'nome': 'São Paulo'});
    }, base: 'http://api.test/base/');

    final body = await api.getJson(
      '/v1/x',
      query: {'platform': 'android', 'q': 'a b'},
    );

    expect(body, {'ok': true, 'nome': 'São Paulo'});
    expect(requested.path, '/base/v1/x');
    expect(requested.queryParameters, {'platform': 'android', 'q': 'a b'});
  });

  test('problem+json vira ApiProblem com código estável', () async {
    final api = _client(
      (_) async => _json(401, {
        'type': 'urn:tonis:problem:step-up-required',
        'title': 'Confirme sua identidade',
        'status': 401,
        'code': 'step-up-required',
      }, type: 'application/problem+json'),
    );
    await expectLater(
      api.getJson('/v1/x'),
      throwsA(
        isA<ApiProblem>()
            .having((p) => p.code, 'code', 'step-up-required')
            .having((p) => p.status, 'status', 401),
      ),
    );
  });

  test(
    'erro sem problem+json (ex. HTML de proxy) vira UnexpectedResponse',
    () async {
      final api = _client((_) async => http.Response('<html>502</html>', 502));
      await expectLater(
        api.getJson('/v1/x'),
        throwsA(isA<UnexpectedResponse>()),
      );
    },
  );

  test('200 com corpo que não é JSON vira UnexpectedResponse', () async {
    final api = _client(
      (_) async =>
          http.Response('ok', 200, headers: {'content-type': 'text/plain'}),
    );
    await expectLater(api.getJson('/v1/x'), throwsA(isA<UnexpectedResponse>()));
  });

  test('401 sem corpo vira ApiProblem unauthenticated', () async {
    final api = _client(
      (_) async =>
          http.Response('', 401, headers: {'www-authenticate': 'Bearer'}),
    );
    await expectLater(
      api.getJson('/v1/x'),
      throwsA(
        isA<ApiProblem>().having((p) => p.code, 'code', 'unauthenticated'),
      ),
    );
  });

  test('falha de conexão vira NetworkFailure', () async {
    final api = _client((_) async => throw http.ClientException('sem rede'));
    await expectLater(api.getJson('/v1/x'), throwsA(isA<NetworkFailure>()));
  });

  test('tempo esgotado vira NetworkFailure', () async {
    final api = _client((_) => Completer<http.Response>().future);
    await expectLater(
      api.getJson('/v1/x'),
      throwsA(
        isA<NetworkFailure>().having((f) => f.reason, 'reason', 'timeout'),
      ),
    );
  });

  group('URL base', () {
    test('release exige HTTPS', () {
      expect(
        () => parseApiBaseUrl('http://api.tonis.test', release: true),
        throwsStateError,
      );
      expect(
        parseApiBaseUrl('https://api.tonis.test', release: true).host,
        'api.tonis.test',
      );
    });

    test('debug aceita HTTP local', () {
      expect(
        parseApiBaseUrl('http://10.0.2.2:8080', release: false).port,
        8080,
      );
    });

    test('recusa URL sem esquema ou host', () {
      expect(
        () => parseApiBaseUrl('api.tonis.test', release: false),
        throwsStateError,
      );
      expect(() => parseApiBaseUrl('', release: false), throwsStateError);
    });
  });
}
