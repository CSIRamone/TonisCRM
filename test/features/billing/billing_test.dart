import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/billing/billing_surface_provider.dart';
import 'package:tonis_crm/core/meta/application/client_config_refresh.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/billing/application/billing_providers.dart';
import 'package:tonis_crm/features/billing/data/billing_repository.dart';
import 'package:tonis_crm/features/billing/domain/billing_models.dart';
import 'package:tonis_crm/features/billing/presentation/billing_profile_page.dart';
import 'package:tonis_crm/features/billing/presentation/invoices_section.dart';
import 'package:tonis_crm/features/billing/presentation/pix_checkout_page.dart';
import 'package:tonis_crm/features/subscription/application/subscription_providers.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/subscription/presentation/plans_section.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart' show Seats;

import '../fakes.dart';

final _now = DateTime.utc(2026, 12, 4, 13);

Invoice _invoice(
  String id,
  InvoiceStatus status, {
  int cents = 14970,
  DateTime? expiresAt,
}) => Invoice(
  invoiceId: id,
  number: 7,
  status: status,
  planCode: 'USERS_3',
  cycle: BillingCycle.monthly,
  amount: Money.cents(cents),
  createdAt: _now,
  expiresAt: expiresAt ?? _now.add(const Duration(minutes: 30)),
  periodEnd: status == InvoiceStatus.paid ? DateTime.utc(2027, 1, 4, 13) : null,
  pix: status == InvoiceStatus.awaitingPayment
      ? const PixData(
          qrCode: '00020126580014br.gov.bcb.pix0136teste',
          qrCodeBase64:
              'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
        )
      : null,
);

/// Repositório de cobrança em memória. [statuses] é a sequência de estados no polling.
class FakeBillingRepository implements BillingRepository {
  FakeBillingRepository({this.quoteCents = 15000});

  final int quoteCents;
  ChargeKind nextKind = ChargeKind.period;
  Proration? nextProration;
  final List<String> calls = [];
  final List<InvoiceStatus> statuses = [];
  List<Invoice> list = [];
  Object? chargeError;

  @override
  Future<Quote> quote({
    required String planCode,
    required BillingCycle cycle,
  }) async {
    calls.add('quote $planCode ${cycle.name}');
    return Quote(
      quoteId: 'q1',
      kind: nextKind,
      proration: nextProration,
      planCode: planCode,
      cycle: cycle,
      amount: Money.cents(quoteCents),
      expiresAt: _now.add(const Duration(minutes: 15)),
    );
  }

  @override
  Future<Invoice> createPixCharge(String quoteId) async {
    calls.add('charge $quoteId');
    if (chargeError != null) throw chargeError!;
    return _invoice('inv-1', InvoiceStatus.awaitingPayment, cents: quoteCents);
  }

  @override
  Future<List<Invoice>> invoices() async {
    calls.add('invoices');
    return list;
  }

  @override
  Future<Invoice> invoice(String invoiceId) async {
    calls.add('invoice $invoiceId');
    final status = statuses.length > 1 ? statuses.removeAt(0) : statuses.first;
    return _invoice(invoiceId, status);
  }

  @override
  Future<Uint8List> receipt(String invoiceId) async => Uint8List(0);

  BillingProfile profileValue = const BillingProfile();
  final List<Object> failNext = [];
  final List<Map<String, dynamic>> saved = [];

  @override
  Future<BillingProfile> profile() async => profileValue;

  @override
  Future<BillingProfile> saveProfile(BillingProfileInput input) async {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
    saved.add(input.toJson());
    profileValue = BillingProfile(
      legalName: input.legalName,
      document: input.document.replaceAll(RegExp(r'[^0-9A-Z]'), ''),
      version: input.version + 1,
    );
    return profileValue;
  }
}

void main() {
  test('polling: 3 s no primeiro minuto, depois 10 s', () {
    expect(pixPollInterval(Duration.zero), const Duration(seconds: 3));
    expect(
      pixPollInterval(const Duration(seconds: 59)),
      const Duration(seconds: 3),
    );
    expect(
      pixPollInterval(const Duration(minutes: 1)),
      const Duration(seconds: 10),
    );
  });

  test('fatura do contrato, com estado desconhecido tolerado', () {
    final json = {
      'invoiceId': 'i1',
      'number': 42,
      'status': 'AWAITING_PAYMENT',
      'planCode': 'USERS_5',
      'cycle': 'ANNUAL',
      'method': 'PIX',
      'amount': {'amountCents': 249500, 'currency': 'BRL'},
      'createdAt': '2026-12-04T13:00:00Z',
      'expiresAt': '2026-12-04T13:30:00Z',
      'pix': {'qrCode': 'abc', 'qrCodeBase64': null, 'ticketUrl': null},
    };
    final invoice = Invoice.fromJson(json);
    expect(invoice.status, InvoiceStatus.awaitingPayment);
    expect(invoice.amount, const Money.cents(249500));
    expect(invoice.pix?.qrCode, 'abc');
    expect(
      Invoice.fromJson({...json, 'status': 'NOVO', 'pix': null}).status,
      InvoiceStatus.unknown,
    );
  });

  group('PixCheckoutView', () {
    testWidgets('mostra QR e copia e cola e atualiza sozinha até pago', (
      tester,
    ) async {
      final billing = FakeBillingRepository()
        ..statuses.addAll([
          InvoiceStatus.awaitingPayment,
          InvoiceStatus.awaitingPayment,
          InvoiceStatus.paid,
        ]);
      final subscription = FakeSubscriptionRepository(
        const SubscriptionView.neutral(
          accessMode: AccessMode.full,
          attentionRequired: false,
        ),
      );
      // Sem pumpAndSettle: o indicador de progresso anima sem parar e o relógio falso
      // avançaria o polling até o fim antes das verificações.
      tester.view.physicalSize = const Size(900, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            billingRepositoryProvider.overrideWithValue(billing),
            subscriptionRepositoryProvider.overrideWithValue(subscription),
            nowProvider.overrideWithValue(() => _now),
          ],
          child: MaterialApp(
            theme: ConcreteTheme.light(),
            home: const Scaffold(body: PixCheckoutView(invoiceId: 'inv-1')),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(find.text('Pague com Pix'), findsOneWidget);
      expect(find.bySemanticsLabel('QR code do Pix'), findsOneWidget);
      expect(
        find.text('00020126580014br.gov.bcb.pix0136teste'),
        findsOneWidget,
      );
      expect(find.text('Copiar código'), findsOneWidget);
      expect(
        find.textContaining('Válido até 10:30 de 04/12/2026'),
        findsOneWidget,
      );

      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      expect(find.text('Pague com Pix'), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      expect(find.text('Pagamento confirmado'), findsOneWidget);
      expect(find.text('Assinatura ativa até 04/01/2027.'), findsOneWidget);
      final polls = billing.calls.where((c) => c.startsWith('invoice ')).length;

      // Pago: o polling para.
      await tester.pump(const Duration(seconds: 30));
      expect(
        billing.calls.where((c) => c.startsWith('invoice ')).length,
        polls,
      );
    });

    testWidgets('Pix expirado e divergência têm mensagens próprias', (
      tester,
    ) async {
      final billing = FakeBillingRepository()
        ..statuses.add(InvoiceStatus.divergent);
      await pumpPage(
        tester,
        const Scaffold(body: PixCheckoutView(invoiceId: 'inv-1')),
        overrides: [
          billingRepositoryProvider.overrideWithValue(billing),
          nowProvider.overrideWithValue(() => _now),
        ],
      );
      expect(find.text('Pagamento em conferência'), findsOneWidget);
      expect(find.textContaining('Não pague de novo'), findsOneWidget);
    });
  });

  group('PlansSection com pagamento', () {
    final trialView = AdminSubscriptionView(
      displayStatus: DisplayStatus.trialing,
      accessMode: AccessMode.full,
      planCode: 'TRIAL',
      trialEndsAt: _now.add(const Duration(days: 10)),
      seats: const Seats(used: 2, limit: 5),
    );

    PlanOffer offer(int seats, int monthly) => PlanOffer(
      code: 'USERS_$seats',
      seatLimit: seats,
      prices: [
        PlanPrice(
          priceId: 'm$seats',
          cycle: BillingCycle.monthly,
          amount: Money.cents(monthly),
        ),
        PlanPrice(
          priceId: 'a$seats',
          cycle: BillingCycle.annual,
          amount: Money.cents(monthly * 10),
        ),
      ],
    );

    Future<(FakeBillingRepository, GoRouter)> pumpPlans(
      WidgetTester tester,
      BillingSurface surface, {
      FakeBillingRepository? billing,
      AdminSubscriptionView? view,
      List<PlanOffer>? offers,
    }) async {
      final repo = billing ?? FakeBillingRepository();
      final current = view ?? trialView;
      final subscription = FakeSubscriptionRepository(
        current,
        offers: offers ?? [offer(3, 14970)],
      );
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => Scaffold(
              body: SingleChildScrollView(
                child: PlansSection(view: current, now: _now),
              ),
            ),
          ),
          GoRoute(
            path: '/cobranca/pix/:id',
            builder: (context, state) =>
                Text('pix ${state.pathParameters['id']}'),
          ),
        ],
      );
      addTearDown(router.dispose);
      tester.view.physicalSize = const Size(900, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            billingRepositoryProvider.overrideWithValue(repo),
            subscriptionRepositoryProvider.overrideWithValue(subscription),
            billingSurfaceProvider.overrideWithValue(surface),
            nowProvider.overrideWithValue(() => _now),
          ],
          child: MaterialApp.router(
            theme: ConcreteTheme.light(),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      return (repo, router);
    }

    testWidgets('portal: confirma o valor cotado pelo servidor e abre o Pix', (
      tester,
    ) async {
      final (billing, _) = await pumpPlans(tester, BillingSurface.portal);
      expect(find.text('Pagar no navegador'), findsNothing);

      await tester.tap(find.text('Pagar com Pix'));
      await tester.pumpAndSettle();
      // O diálogo mostra o valor da cotação (servidor), não o do catálogo em cache.
      expect(find.text('Confirmar pagamento'), findsOneWidget);
      expect(find.text(const Money.cents(15000).format()), findsOneWidget);

      await tester.tap(find.text('Gerar Pix'));
      await tester.pumpAndSettle();
      expect(find.text('pix inv-1'), findsOneWidget);
      expect(billing.calls, ['invoices', 'quote USERS_3 monthly', 'charge q1']);
    });

    testWidgets('portal: cancelar não gera cobrança', (tester) async {
      final (billing, _) = await pumpPlans(tester, BillingSurface.portal);
      await tester.tap(find.text('Pagar com Pix'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(billing.calls.where((c) => c.startsWith('charge')), isEmpty);
    });

    testWidgets(
      'portal: com Pix aberto, retoma o mesmo em vez de cobrar de novo',
      (tester) async {
        final billing = FakeBillingRepository()
          ..list = [_invoice('inv-open', InvoiceStatus.awaitingPayment)];
        await pumpPlans(tester, BillingSurface.portal, billing: billing);
        await tester.tap(find.text('Pagar com Pix'));
        await tester.pumpAndSettle();
        expect(find.text('pix inv-open'), findsOneWidget);
        expect(billing.calls, ['invoices']);
      },
    );

    testWidgets('portal: erro do servidor vira mensagem em pt-BR', (
      tester,
    ) async {
      final billing = FakeBillingRepository()
        ..chargeError = const ApiProblem(
          status: 503,
          code: 'payment-gateway-unavailable',
          title: '',
        );
      await pumpPlans(tester, BillingSurface.portal, billing: billing);
      await tester.tap(find.text('Pagar com Pix'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Gerar Pix'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Não foi possível gerar o Pix agora. Tente de novo em instantes.',
        ),
        findsOneWidget,
      );
    });

    group('troca de plano', () {
      final active = AdminSubscriptionView(
        displayStatus: DisplayStatus.active,
        accessMode: AccessMode.full,
        planCode: 'USERS_3',
        cycle: BillingCycle.monthly,
        currentPeriodStart: _now.subtract(const Duration(days: 18)),
        currentPeriodEnd: _now.add(const Duration(days: 12)),
        seats: const Seats(used: 2, limit: 3),
      );

      testWidgets('upgrade no meio do período mostra o pro-rata do servidor', (
        tester,
      ) async {
        final billing = FakeBillingRepository(quoteCents: 3992)
          ..nextKind = ChargeKind.upgrade
          ..nextProration = Proration(
            remainingDays: 12,
            periodDays: 30,
            periodEnd: _now.add(const Duration(days: 12)),
          );
        await pumpPlans(
          tester,
          BillingSurface.portal,
          billing: billing,
          view: active,
          offers: [offer(3, 14970), offer(5, 24950)],
        );
        expect(
          find.text('A renovação abre 7 dias antes do vencimento.'),
          findsOneWidget,
        );
        await tester.tap(find.text('Fazer upgrade'));
        await tester.pumpAndSettle();
        expect(find.text('Confirmar upgrade'), findsOneWidget);
        expect(find.text(const Money.cents(3992).format()), findsOneWidget);
        expect(
          find.textContaining('12 de 30 dias, até 16/12/2026'),
          findsOneWidget,
        );
        await tester.tap(find.text('Gerar Pix'));
        await tester.pumpAndSettle();
        expect(billing.calls, [
          'invoices',
          'quote USERS_5 monthly',
          'charge q1',
        ]);
      });

      testWidgets('outro ciclo antes da janela espera a renovação', (
        tester,
      ) async {
        await pumpPlans(
          tester,
          BillingSurface.portal,
          view: active,
          offers: [offer(3, 14970), offer(5, 24950)],
        );
        await tester.tap(find.text('Anual'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Disponível na renovação, a partir de 7 dias antes do vencimento.',
          ),
          findsNWidgets(2),
        );
        expect(find.text('Fazer upgrade'), findsNothing);
      });

      testWidgets('na janela de renovação, renova ou troca de plano', (
        tester,
      ) async {
        await pumpPlans(
          tester,
          BillingSurface.portal,
          view: active.copyWith(
            displayStatus: DisplayStatus.expiring,
            currentPeriodEnd: _now.add(const Duration(days: 5)),
          ),
          offers: [offer(3, 14970), offer(5, 24950)],
        );
        expect(find.text('Renovar com Pix'), findsOneWidget);
        expect(find.text('Trocar na renovação'), findsOneWidget);
      });

      testWidgets('cancelada reativa e preço congelado aparece', (
        tester,
      ) async {
        await pumpPlans(
          tester,
          BillingSurface.portal,
          view: active.copyWith(
            displayStatus: DisplayStatus.canceled,
            accessMode: AccessMode.none,
            contractedPrice: const Money.cents(14970),
            contractedPriceEndsAt: DateTime.parse('2027-06-01T10:00:00-03:00'),
          ),
          offers: [offer(3, 14970)],
        );
        expect(find.text('Reativar com Pix'), findsOneWidget);
        expect(find.textContaining('vale até 01/06/2027'), findsOneWidget);
      });
    });

    testWidgets(
      'Android (checkoutLink): só o botão do navegador, sem Pix no app',
      (tester) async {
        final (billing, _) = await pumpPlans(
          tester,
          BillingSurface.checkoutLink,
        );
        expect(find.text('Pagar com Pix'), findsNothing);
        expect(find.text('Pagar no navegador'), findsOneWidget);
        expect(billing.calls, isEmpty);
      },
    );
  });

  testWidgets('faturas: Pix aberto tem atalho; sem download fora do web', (
    tester,
  ) async {
    final billing = FakeBillingRepository()
      ..list = [
        _invoice('inv-open', InvoiceStatus.awaitingPayment),
        _invoice('inv-paid', InvoiceStatus.paid),
      ];
    await pumpPage(
      tester,
      const Scaffold(body: SingleChildScrollView(child: InvoicesSection())),
      overrides: [billingRepositoryProvider.overrideWithValue(billing)],
    );
    expect(find.text('Faturas'), findsOneWidget);
    expect(find.text('Abrir Pix'), findsOneWidget);
    expect(find.textContaining('Aguardando pagamento'), findsOneWidget);
    expect(find.textContaining('Paga'), findsOneWidget);
    // Testes rodam fora do navegador: o botão de recibo só existe no portal web.
    expect(find.text('Recibo'), findsNothing);
  });

  group('dados de faturamento', () {
    late FakeAuthController auth;

    Future<FakeBillingRepository> pumpProfile(
      WidgetTester tester, {
      BillingProfile profile = const BillingProfile(),
    }) async {
      auth = FakeAuthController();
      final repo = FakeBillingRepository()..profileValue = profile;
      await pumpPage(
        tester,
        Scaffold(
          body: Consumer(
            builder: (context, ref, _) =>
                switch (ref.watch(billingProfileProvider)) {
                  AsyncData(value: final p) => BillingProfileForm(
                    key: ValueKey(p.version),
                    profile: p,
                  ),
                  _ => const SizedBox.shrink(),
                },
          ),
        ),
        overrides: [
          billingRepositoryProvider.overrideWithValue(repo),
          sessionControllerProvider.overrideWith(() => SignedIn('me')),
          authControllerProvider.overrideWith(() => auth),
        ],
      );
      return repo;
    }

    Finder field(String label) => find.widgetWithText(TextField, label);

    testWidgets('CPF/CNPJ inválido não vai ao servidor; válido salva', (
      tester,
    ) async {
      final repo = await pumpProfile(tester);
      await tester.enterText(field('Nome ou razão social'), 'Empresa Ltda');
      await tester.enterText(field('CPF ou CNPJ'), '11.222.333/0001-80');
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(find.text('CPF ou CNPJ inválido.'), findsOneWidget);
      expect(repo.saved, isEmpty);

      await tester.enterText(field('CPF ou CNPJ'), '11.222.333/0001-81');
      await tester.enterText(field('UF'), 'sp');
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.saved.single['document'], '11.222.333/0001-81');
      expect(repo.saved.single['version'], 0);
      expect(repo.saved.single['email'], isNull);
      expect(find.text('Dados de faturamento salvos.'), findsOneWidget);
    });

    testWidgets('pede MFA e mostra conflito de versão', (tester) async {
      final repo = await pumpProfile(
        tester,
        profile: const BillingProfile(
          legalName: 'Empresa Ltda',
          document: '52998224725',
          documentType: 'CPF',
          version: 3,
        ),
      );
      expect(find.text('529.982.247-25'), findsOneWidget);
      repo.failNext
        ..add(
          const ApiProblem(status: 401, code: 'step-up-required', title: ''),
        )
        ..add(
          const ApiProblem(status: 409, code: 'version-conflict', title: ''),
        );
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        '123456',
      );
      await tester.tap(find.text('Confirmar'));
      await tester.pumpAndSettle();
      expect(auth.stepUps, ['123456']);
      expect(find.textContaining('Outra pessoa alterou'), findsOneWidget);
      expect(repo.saved, isEmpty);
    });
  });
}
