import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/auth/presentation/login_page.dart';

import '../../core/auth/auth_test_support.dart';

/// PNG 1x1 transparente (o QR de verdade vem do servidor).
const _png =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=';

void main() {
  late MemoryRefreshTokenStore store;
  late List<String> requests;

  setUp(() {
    store = MemoryRefreshTokenStore();
    requests = [];
  });

  Future<ProviderContainer> pump(
    WidgetTester tester,
    Future<http.Response> Function(http.Request req) handler, {
    String? next,
  }) async {
    tester.view.physicalSize = const Size(900, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(
          path: '/login',
          builder: (_, _) => LoginPage(next: next),
        ),
        GoRoute(path: '/', builder: (_, _) => const Text('início')),
        GoRoute(path: '/equipe', builder: (_, _) => const Text('equipe')),
      ],
    );
    addTearDown(router.dispose);
    final container = ProviderContainer(
      overrides: [
        refreshTokenStoreProvider.overrideWithValue(store),
        authRepositoryProvider.overrideWithValue(
          fakeAuthRepository(handler, requests: requests),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          theme: ConcreteTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> credentials(WidgetTester tester) async {
    await tester.enterText(
      find.widgetWithText(TextField, 'E-mail'),
      ' ana@empresa.test ',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Senha'),
      'senha-longa-123',
    );
    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
  }

  testWidgets('login com TOTP já cadastrado vai ao destino seguro', (
    tester,
  ) async {
    final c = await pump(tester, (req) async {
      switch (req.url.path) {
        case '/v1/auth/login':
          return jsonResponse(200, {
            'challengeToken': 'ch-1',
            'mfa': 'VERIFY',
            'expiresAt': '2030-01-01T00:00:00Z',
          });
        case '/v1/auth/mfa':
          final body = jsonDecode(req.body) as Map<String, dynamic>;
          if (body['code'] != '123456') return problem(401, 'mfa-invalid');
          return jsonResponse(200, {
            'accessToken': fakeJwt('m-ana'),
            'refreshToken': 'rt-1',
          });
      }
      return problem(404, 'not-found');
    }, next: '/equipe');

    await credentials(tester);
    expect(requests.first, contains('"email":"ana@empresa.test"'));
    expect(find.text('Verificação em duas etapas'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Código'), '111111');
    await tester.tap(find.widgetWithText(FilledButton, 'Entrar'));
    await tester.pumpAndSettle();
    expect(find.text('Verificação em duas etapas'), findsOneWidget);
    expect(store.token, isNull);

    await tester.enterText(find.widgetWithText(TextField, 'Código'), '123456');
    await tester.tap(find.widgetWithText(FilledButton, 'Entrar'));
    await tester.pumpAndSettle();
    expect(find.text('equipe'), findsOneWidget);
    expect(store.token, 'rt-1');
    expect(c.read(sessionControllerProvider)?.memberId, 'm-ana');
    expect(c.read(authControllerProvider), AuthStatus.signedIn);
    expect(requests.last, contains('"client":"MOBILE"'));
  });

  testWidgets('primeiro login: cadastra o TOTP e mostra os códigos uma vez', (
    tester,
  ) async {
    await pump(tester, (req) async {
      if (req.url.path == '/v1/auth/login') {
        return jsonResponse(200, {
          'challengeToken': 'ch-1',
          'mfa': 'ENROLL',
          'expiresAt': '2030-01-01T00:00:00Z',
          'enrollment': {
            'secret': 'JBSWY3DPEHPK3PXPJBSW',
            'otpauthUri':
                'otpauth://totp/Tonis:ana?secret=JBSWY3DPEHPK3PXPJBSW',
            'qrPngBase64': _png,
          },
        });
      }
      return jsonResponse(200, {
        'accessToken': fakeJwt('m-ana'),
        'refreshToken': 'rt-1',
        'recoveryCodes': ['aaaaa-11111', 'bbbbb-22222'],
      });
    }, next: '//evil.test');

    await credentials(tester);
    expect(find.text('Ative a verificação em duas etapas'), findsOneWidget);
    expect(find.text('JBSW Y3DP EHPK 3PXP JBSW'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Código'), '123456');
    await tester.tap(find.text('Ativar e entrar'));
    await tester.pumpAndSettle();
    expect(find.text('Guarde seus códigos de recuperação'), findsOneWidget);
    expect(find.textContaining('aaaaa-11111'), findsOneWidget);

    // Só continua depois de confirmar que guardou; next inseguro vira "/".
    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
    expect(find.text('Guarde seus códigos de recuperação'), findsOneWidget);
    await tester.tap(find.text('Guardei os códigos em lugar seguro'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
    expect(find.text('início'), findsOneWidget);
  });

  testWidgets('senha errada mostra o erro sem dizer se o e-mail existe', (
    tester,
  ) async {
    await pump(tester, (_) async => problem(401, 'invalid-credentials'));
    await credentials(tester);
    expect(find.text('Verificação em duas etapas'), findsNothing);
    expect(find.textContaining('E-mail ou senha'), findsOneWidget);
  });
}
