import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/session/session.dart';

import 'auth_test_support.dart';

void main() {
  late MemoryRefreshTokenStore store;
  late List<String> requests;

  ProviderContainer container(
    Future<http.Response> Function(http.Request req) handler,
  ) {
    final c = ProviderContainer(
      overrides: [
        refreshTokenStoreProvider.overrideWithValue(store),
        authRepositoryProvider.overrideWithValue(
          fakeAuthRepository(handler, requests: requests),
        ),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  Future<AuthStatus> settled(ProviderContainer c) async {
    c.read(authControllerProvider);
    for (var i = 0; i < 20; i++) {
      await Future<void>.delayed(Duration.zero);
      final s = c.read(authControllerProvider);
      if (s != AuthStatus.restoring) return s;
    }
    return c.read(authControllerProvider);
  }

  setUp(() {
    store = MemoryRefreshTokenStore();
    requests = [];
  });

  test('sem refresh guardado: sai sem chamar o servidor', () async {
    final c = container((_) async => throw StateError('não deveria chamar'));
    expect(await settled(c), AuthStatus.signedOut);
    expect(c.read(sessionControllerProvider), isNull);
    expect(requests, isEmpty);
  });

  test('com refresh guardado: retoma a sessão e guarda o novo token', () async {
    store.token = 'rt-1';
    final c = container(
      (_) async => jsonResponse(200, {
        'accessToken': fakeJwt('m-1'),
        'refreshToken': 'rt-2',
      }),
    );
    expect(await settled(c), AuthStatus.signedIn);
    expect(c.read(sessionControllerProvider)?.memberId, 'm-1');
    expect(store.token, 'rt-2');
    expect(requests, ['POST /v1/auth/refresh {"refreshToken":"rt-1"}']);
  });

  test('refresh recusado (reuso/expirado): apaga o token e sai', () async {
    store.token = 'rt-velho';
    final c = container((_) async => problem(401, 'session-expired'));
    expect(await settled(c), AuthStatus.signedOut);
    expect(store.token, isNull);
    expect(c.read(sessionControllerProvider), isNull);
  });

  test('sem rede ao abrir: sai, mas mantém o token para depois', () async {
    store.token = 'rt-1';
    final c = container((_) async => throw http.ClientException('offline'));
    expect(await settled(c), AuthStatus.signedOut);
    expect(store.token, 'rt-1');
  });

  test('refreshes simultâneos compartilham uma única troca', () async {
    store.token = 'rt-1';
    final gate = Completer<void>();
    var n = 0;
    final c = container((_) async {
      n++;
      if (n > 1) await gate.future;
      return jsonResponse(200, {
        'accessToken': fakeJwt('m-1'),
        'refreshToken': 'rt-${n + 1}',
      });
    });
    expect(await settled(c), AuthStatus.signedIn);

    final notifier = c.read(authControllerProvider.notifier);
    final a = notifier.refresh();
    final b = notifier.refresh();
    expect(identical(a, b), isTrue);
    gate.complete();
    expect(await Future.wait([a, b]), [true, true]);
    expect(n, 2);
    expect(store.token, 'rt-3');
  });

  test('logout apaga o token mesmo se o servidor falhar', () async {
    store.token = 'rt-1';
    var calls = 0;
    final c = container((req) async {
      calls++;
      if (req.url.path == '/v1/auth/logout') {
        throw http.ClientException('offline');
      }
      return jsonResponse(200, {
        'accessToken': fakeJwt('m-1'),
        'refreshToken': 'rt-2',
      });
    });
    expect(await settled(c), AuthStatus.signedIn);
    await c.read(authControllerProvider.notifier).logout();
    expect(c.read(authControllerProvider), AuthStatus.signedOut);
    expect(c.read(sessionControllerProvider), isNull);
    expect(store.token, isNull);
    expect(calls, 2);
  });

  test('step-up troca só o access token da sessão', () async {
    store.token = 'rt-1';
    final c = container((req) async {
      if (req.url.path == '/v1/auth/step-up') {
        return jsonResponse(200, {'accessToken': fakeJwt('m-1x')});
      }
      return jsonResponse(200, {
        'accessToken': fakeJwt('m-1'),
        'refreshToken': 'rt-2',
      });
    });
    expect(await settled(c), AuthStatus.signedIn);
    await c.read(authControllerProvider.notifier).stepUp(code: '123456');
    final session = c.read(sessionControllerProvider)!;
    expect(session.accessToken, fakeJwt('m-1x'));
    expect(session.memberId, 'm-1');
    expect(requests.last, 'POST /v1/auth/step-up {"code":"123456"}');
    expect(store.token, 'rt-2');
  });
}
