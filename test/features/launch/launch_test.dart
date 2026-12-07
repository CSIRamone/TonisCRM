import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/account/application/account_providers.dart';
import 'package:tonis_crm/features/account/data/account_repository.dart';
import 'package:tonis_crm/features/account/presentation/account_page.dart';
import 'package:tonis_crm/features/assistant/application/assistant_providers.dart';
import 'package:tonis_crm/features/assistant/data/byok_key_store.dart';
import 'package:tonis_crm/features/auth/presentation/password_setup_page.dart';
import 'package:tonis_crm/features/legal/domain/legal_texts.dart';
import 'package:tonis_crm/features/legal/presentation/legal_page.dart';
import 'package:tonis_crm/features/onboarding/application/onboarding_providers.dart';
import 'package:tonis_crm/features/onboarding/domain/onboarding.dart';
import 'package:tonis_crm/features/onboarding/presentation/onboarding_checklist.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../../core/auth/auth_test_support.dart';
import '../fakes.dart';

class FakeAccountRepository implements AccountRepository {
  FakeAccountRepository(this.preview);

  DeletionPreview preview;
  final List<String> deleted = [];
  final List<Object> failNext = [];

  @override
  Future<DeletionPreview> deletionPreview() async => preview;

  @override
  Future<void> deleteAccount(String confirmation) async {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
    deleted.add(confirmation);
  }
}

void main() {
  group('termos no primeiro acesso', () {
    testWidgets('sem aceitar não envia; aceito, manda a versão', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(900, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final requests = <String>[];
      final router = GoRouter(
        initialLocation: '/primeiro-acesso',
        routes: [
          GoRoute(
            path: '/primeiro-acesso',
            builder: (_, _) => const PasswordSetupPage(),
          ),
          GoRoute(
            path: '/termos',
            builder: (_, _) => const LegalPage(document: termsOfUse),
          ),
          GoRoute(path: '/login', builder: (_, _) => const Text('login')),
        ],
      );
      addTearDown(router.dispose);
      final container = ProviderContainer(
        overrides: [
          refreshTokenStoreProvider.overrideWithValue(
            MemoryRefreshTokenStore(),
          ),
          authRepositoryProvider.overrideWithValue(
            fakeAuthRepository((req) async {
              if (req.url.path == '/v1/auth/password-setup') {
                return http.Response('', 202);
              }
              return jsonResponse(200, {
                'challengeToken': 'ch-1',
                'mfa': 'VERIFY',
                'expiresAt': '2030-01-01T00:00:00Z',
              });
            }, requests: requests),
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
      await tester.enterText(
        find.widgetWithText(TextField, 'E-mail'),
        'ana@empresa.test',
      );
      await tester.tap(find.text('Receber código'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Código do e-mail'),
        '123456',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Nova senha'),
        'uma frase bem longa',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Repita a senha'),
        'uma frase bem longa',
      );
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Para continuar, aceite os Termos de Uso e a Política de Privacidade.',
        ),
        findsOneWidget,
      );
      expect(requests.where((r) => r.contains('verify-email')), isEmpty);

      // Os termos abrem sem login e voltam ao formulário.
      await tester.tap(find.text('Ler os Termos de Uso'));
      await tester.pumpAndSettle();
      expect(find.text('Termos de Uso'), findsOneWidget);
      expect(find.text(kLegalDraftNotice), findsOneWidget);
      router.pop();
      await tester.pumpAndSettle();

      await tester.tap(
        find.text('Li e aceito os Termos de Uso e a Política de Privacidade.'),
      );
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();
      final verify = requests.lastWhere(
        (r) => r.startsWith('POST /v1/auth/verify-email '),
      );
      expect(
        jsonDecode(verify.substring('POST /v1/auth/verify-email '.length)),
        containsPair('termsVersion', kTermsVersion),
      );
    });
  });

  group('minha conta', () {
    late FakeAccountRepository repo;
    late MemoryByokKeyStore keys;

    Future<ProviderContainer> pump(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1000, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/conta',
        routes: [
          GoRoute(path: '/conta', builder: (_, _) => const AccountPage()),
          GoRoute(
            path: '/login',
            builder: (_, _) => const Scaffold(body: Text('tela login')),
          ),
          GoRoute(
            path: '/privacidade',
            builder: (_, _) => const LegalPage(document: privacyPolicy),
          ),
        ],
      );
      addTearDown(router.dispose);
      final container = ProviderContainer(
        retry: (_, _) => null,
        overrides: [
          accountRepositoryProvider.overrideWithValue(repo),
          byokKeyStoreProvider.overrideWithValue(keys),
          sessionControllerProvider.overrideWith(() => SignedIn('bruno')),
          meProvider.overrideWith(
            (ref) async => fakeMe('bruno', MemberRole.seller),
          ),
          authControllerProvider.overrideWith(FakeAuthController.new),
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

    setUp(() {
      repo = FakeAccountRepository(
        const DeletionPreview(
          closesOrganization: false,
          confirmation: 'EXCLUIR',
        ),
      );
      keys = MemoryByokKeyStore();
    });

    testWidgets('vendedor exclui digitando EXCLUIR; limpa a chave e sai', (
      tester,
    ) async {
      await keys.write('bruno', 'sk-ant-teste-123456789');
      final c = await pump(tester);
      expect(find.text('bruno@empresa.test'), findsOneWidget);
      await tester.tap(find.text('Política de Privacidade'));
      await tester.pumpAndSettle();
      expect(find.text('1. Quem trata os dados'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Excluir minha conta'));
      await tester.pumpAndSettle();
      expect(find.text('Para confirmar, digite: EXCLUIR'), findsOneWidget);
      FilledButton button() => tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Excluir conta'),
      );
      expect(button().onPressed, isNull);
      await tester.enterText(
        find.widgetWithText(TextField, 'Confirmação'),
        'excluir',
      );
      await tester.pump();
      expect(button().onPressed, isNotNull);

      // Pede MFA recente e só então exclui.
      repo.failNext.add(
        const ApiProblem(status: 401, code: 'step-up-required', title: 'MFA'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Excluir conta'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.tap(find.widgetWithText(FilledButton, 'Confirmar'));
      await tester.pumpAndSettle();

      expect(repo.deleted, ['excluir']);
      expect(await keys.read('bruno'), isNull);
      expect(c.read(authControllerProvider), AuthStatus.signedOut);
      expect(find.text('tela login'), findsOneWidget);
      expect(find.text('Sua conta foi excluída.'), findsOneWidget);
    });

    testWidgets('titular vê que encerra a empresa e digita o nome dela', (
      tester,
    ) async {
      repo.preview = const DeletionPreview(
        closesOrganization: true,
        confirmation: 'Padaria Sol',
      );
      await pump(tester);
      await tester.tap(find.text('Excluir minha conta'));
      await tester.pumpAndSettle();
      expect(
        find.text('Você é o titular. Excluir a sua conta encerra a empresa:'),
        findsOneWidget,
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Confirmação'),
        'EXCLUIR',
      );
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Encerrar empresa e excluir'),
            )
            .onPressed,
        isNull,
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Confirmação'),
        'padaria sol',
      );
      await tester.pump();
      await tester.tap(
        find.widgetWithText(FilledButton, 'Encerrar empresa e excluir'),
      );
      await tester.pumpAndSettle();
      expect(repo.deleted, ['padaria sol']);
    });
  });

  group('primeiros passos', () {
    Future<void> pump(WidgetTester tester, Onboarding onboarding) async {
      tester.view.physicalSize = const Size(1000, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(
              body: SingleChildScrollView(child: OnboardingChecklist()),
            ),
          ),
          GoRoute(path: '/clientes', builder: (_, _) => const Text('clientes')),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            onboardingProvider.overrideWith((ref) async => onboarding),
          ],
          child: MaterialApp.router(
            theme: ConcreteTheme.light(),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    test('passos desconhecidos ficam de fora', () {
      final o = Onboarding.fromJson({
        'steps': [
          {'key': 'CUSTOMER', 'done': true},
          {'key': 'NOVO_PASSO', 'done': false},
        ],
      });
      expect(o.steps.single.kind, OnboardingStepKind.customer);
      expect(o.complete, isTrue);
    });

    testWidgets('mostra o progresso, leva à tela e oculta', (tester) async {
      await pump(
        tester,
        const Onboarding([
          OnboardingStep(OnboardingStepKind.customer, false),
          OnboardingStep(OnboardingStepKind.agenda, true),
        ]),
      );
      expect(find.text('Primeiros passos'), findsOneWidget);
      expect(find.text('1/2'), findsOneWidget);
      expect(find.byIcon(Icons.check_box), findsOneWidget);
      await tester.tap(find.text('Cadastre ou importe clientes'));
      await tester.pumpAndSettle();
      expect(find.text('clientes'), findsOneWidget);
      GoRouter.of(tester.element(find.text('clientes'))).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ocultar'));
      await tester.pumpAndSettle();
      expect(find.text('Primeiros passos'), findsNothing);
    });

    testWidgets('tudo feito: não aparece', (tester) async {
      await pump(
        tester,
        const Onboarding([OnboardingStep(OnboardingStepKind.sale, true)]),
      );
      expect(find.text('Primeiros passos'), findsNothing);
    });
  });
}
