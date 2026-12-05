import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/billing/billing_surface_provider.dart';
import 'package:tonis_crm/core/meta/application/client_config_refresh.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/billing/application/billing_providers.dart';
import 'package:tonis_crm/features/billing/data/billing_repository.dart';
import 'package:tonis_crm/features/billing/domain/billing_models.dart';
import 'package:tonis_crm/features/billing/presentation/invoices_section.dart';
import 'package:tonis_crm/features/billing/presentation/pix_checkout_page.dart';
import 'package:tonis_crm/features/subscription/application/subscription_providers.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/subscription/presentation/plans_section.dart';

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
    Future<(FakeBillingRepository, GoRouter)> pumpPlans(
      WidgetTester tester,
      BillingSurface surface, {
      FakeBillingRepository? billing,
    }) async {
      final repo = billing ?? FakeBillingRepository();
      final subscription = FakeSubscriptionRepository(
        const SubscriptionView.neutral(
          accessMode: AccessMode.full,
          attentionRequired: false,
        ),
        offers: [
          const PlanOffer(
            code: 'USERS_3',
            seatLimit: 3,
            prices: [
              PlanPrice(
                priceId: 'm3',
                cycle: BillingCycle.monthly,
                amount: Money.cents(14970),
              ),
            ],
          ),
        ],
      );
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const Scaffold(
              body: SingleChildScrollView(
                child: PlansSection(currentPlanCode: 'TRIAL', seatsUsed: 2),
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
}
