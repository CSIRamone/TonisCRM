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

  group('escrita e autenticação', () {
    test('envia Bearer da sessão, corpo JSON e Idempotency-Key', () async {
      late http.Request seen;
      final api = ApiClient(
        baseUrl: Uri.parse('http://api.test'),
        accessToken: () => 'tok-123',
        httpClient: MockClient((req) async {
          seen = req;
          return _json(201, {'inviteId': 'i-1'});
        }),
      );

      final body = await api.send(
        'POST',
        '/v1/invites',
        body: {'email': 'ana@empresa.test', 'role': 'SELLER'},
        idempotencyKey: 'k-1',
      );

      expect(body, {'inviteId': 'i-1'});
      expect(seen.method, 'POST');
      expect(seen.headers['Authorization'], 'Bearer tok-123');
      expect(seen.headers['Idempotency-Key'], 'k-1');
      expect(seen.headers['Content-Type'], startsWith('application/json'));
      expect(jsonDecode(seen.body), {
        'email': 'ana@empresa.test',
        'role': 'SELLER',
      });
    });

    test('sem sessão não manda Authorization', () async {
      late http.Request seen;
      final api = _client((req) async {
        seen = req;
        return _json(200, {});
      });
      await api.getJson('/v1/x');
      expect(seen.headers.containsKey('Authorization'), isFalse);
    });

    test('204 devolve null', () async {
      final api = _client((_) async => http.Response('', 204));
      expect(await api.send('DELETE', '/v1/members/m-1'), isNull);
    });

    test('202 sem corpo (cadastro, primeiro acesso) devolve null', () async {
      final api = _client((_) async => http.Response('', 202));
      expect(await api.send('POST', '/v1/auth/password-setup'), isNull);
    });

    test('lista JSON e tipo errado', () async {
      final api = _client((_) async => _json(200, [1, 2]));
      expect(await api.getJsonList('/v1/catalog/plans'), [1, 2]);
      await expectLater(
        api.getJson('/v1/catalog/plans'),
        throwsA(isA<UnexpectedResponse>()),
      );
    });

    test('problem+json em escrita vira ApiProblem', () async {
      final api = _client(
        (_) async => _json(409, {
          'code': 'seat-limit-reached',
          'title': 'x',
        }, type: 'application/problem+json'),
      );
      await expectLater(
        api.send('POST', '/v1/invites', body: {}),
        throwsA(
          isA<ApiProblem>().having((p) => p.code, 'code', 'seat-limit-reached'),
        ),
      );
    });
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

  test('getBytes devolve o corpo binário e trata problem+json', () async {
    final api = _client((req) async {
      expect(req.headers['Accept'], 'application/pdf');
      if (req.url.path.endsWith('/ok')) {
        return http.Response.bytes(
          [0x25, 0x50, 0x44, 0x46],
          200,
          headers: {'content-type': 'application/pdf'},
        );
      }
      return _json(409, {
        'code': 'invoice-not-paid',
        'title': 'x',
      }, type: 'application/problem+json');
    });
    expect(await api.getBytes('/ok', accept: 'application/pdf'), [
      0x25,
      0x50,
      0x44,
      0x46,
    ]);
    await expectLater(
      api.getBytes('/nao', accept: 'application/pdf'),
      throwsA(
        isA<ApiProblem>().having((p) => p.code, 'code', 'invoice-not-paid'),
      ),
    );
  });

  test('portal de cobrança: só /cobranca, sem query, HTTPS em release', () {
    expect(
      webPortalBillingUri('https://app.tonis.com.br/qualquer?x=1#f').toString(),
      'https://app.tonis.com.br/cobranca',
    );
    expect(
      () => webPortalBillingUri('http://app.tonis.com.br', release: true),
      throwsStateError,
    );
    expect(() => webPortalBillingUri('nada'), throwsStateError);
  });

  group('token vencido', () {
    ApiClient withRefresh(
      MockClientHandler handler, {
      required String? Function() token,
      required Future<bool> Function() refresh,
    }) => ApiClient(
      baseUrl: Uri.parse('http://api.test'),
      httpClient: MockClient(handler),
      accessToken: token,
      refreshSession: refresh,
    );

    test('401 com token: renova e repete uma vez com o token novo', () async {
      var token = 'velho';
      final seen = <String>[];
      final api = withRefresh(
        (req) async {
          seen.add(
            '${req.headers['Authorization']} ${req.headers['Idempotency-Key']}',
          );
          return token == 'velho'
              ? _json(401, {
                  'code': 'unauthenticated',
                }, type: 'application/problem+json')
              : _json(200, {'ok': true});
        },
        token: () => token,
        refresh: () async {
          token = 'novo';
          return true;
        },
      );
      expect(await api.send('POST', '/v1/x', idempotencyKey: 'k1'), {
        'ok': true,
      });
      expect(seen, ['Bearer velho k1', 'Bearer novo k1']);
    });

    test('step-up-required não dispara refresh', () async {
      var refreshed = 0;
      final api = withRefresh(
        (_) async => _json(401, {
          'status': 401,
          'code': 'step-up-required',
          'title': '',
        }, type: 'application/problem+json'),
        token: () => 't',
        refresh: () async {
          refreshed++;
          return true;
        },
      );
      await expectLater(
        api.send('POST', '/v1/x'),
        throwsA(
          isA<ApiProblem>().having((e) => e.code, 'code', 'step-up-required'),
        ),
      );
      expect(refreshed, 0);
    });

    test('sem token ou refresh recusado: devolve o 401 original', () async {
      var calls = 0;
      var refreshed = 0;
      Future<http.Response> handler(http.Request _) async {
        calls++;
        return _json(401, {
          'status': 401,
          'code': 'unauthenticated',
          'title': '',
        }, type: 'application/problem+json');
      }

      final anonymous = withRefresh(
        handler,
        token: () => null,
        refresh: () async {
          refreshed++;
          return true;
        },
      );
      await expectLater(anonymous.getJson('/v1/x'), throwsA(isA<ApiProblem>()));
      expect(refreshed, 0);

      final refused = withRefresh(
        handler,
        token: () => 't',
        refresh: () async {
          refreshed++;
          return false;
        },
      );
      await expectLater(refused.getJson('/v1/x'), throwsA(isA<ApiProblem>()));
      expect(refreshed, 1);
      expect(calls, 2);
    });
  });

  test('cabeçalhos fixos vão em toda requisição', () async {
    final api = ApiClient(
      baseUrl: Uri.parse('http://api.test'),
      httpClient: MockClient((req) async {
        expect(req.headers['X-Tonis-Client'], 'web');
        return _json(200, {});
      }),
      defaultHeaders: const {'X-Tonis-Client': 'web'},
    );
    await api.getJson('/v1/x');
  });

  test('sendText envia CSV em UTF-8 com a chave e devolve o JSON', () async {
    final api = ApiClient(
      baseUrl: Uri.parse('http://api.test'),
      httpClient: MockClient((req) async {
        expect(req.headers['Content-Type'], 'text/csv; charset=utf-8');
        expect(req.headers['Idempotency-Key'], 'k-12345678');
        expect(req.url.queryParameters, {'dryRun': 'true'});
        expect(utf8.decode(req.bodyBytes), 'nome\nSão João');
        return _json(200, {'ok': true});
      }),
    );
    expect(
      await api.sendText(
        '/v1/customers/import',
        text: 'nome\nSão João',
        contentType: 'text/csv',
        query: const {'dryRun': 'true'},
        idempotencyKey: 'k-12345678',
      ),
      {'ok': true},
    );
  });
}
