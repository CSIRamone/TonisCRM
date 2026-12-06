import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/billing/billing_surface_provider.dart';
import 'package:tonis_crm/core/design_system/design_system.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/features/subscription/application/subscription_providers.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/subscription/presentation/plans_section.dart';
import 'package:tonis_crm/features/subscription/presentation/subscription_page.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../fakes.dart';

final _now = DateTime.parse('2026-12-04T10:00:00-03:00');

PlanOffer _offer(int seats, int monthly) => PlanOffer(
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

void main() {
  final trial = SubscriptionView.admin(
    displayStatus: DisplayStatus.trialing,
    accessMode: AccessMode.full,
    planCode: 'TRIAL',
    trialEndsAt: DateTime.parse('2026-12-18T10:00:00-03:00'),
    cutoffAt: DateTime.parse('2026-12-21T10:00:00-03:00'),
    seats: const Seats(used: 2, limit: 5),
  );

  Future<FakeSubscriptionRepository> pump(
    WidgetTester tester,
    SubscriptionView view, {
    bool signedIn = true,
  }) async {
    final repo = FakeSubscriptionRepository(view, offers: [_offer(3, 14970)]);
    await pumpPage(
      tester,
      SubscriptionPage(now: () => _now),
      overrides: [
        subscriptionRepositoryProvider.overrideWithValue(repo),
        if (signedIn)
          sessionControllerProvider.overrideWith(() => SignedIn('owner')),
      ],
    );
    return repo;
  }

  testWidgets('sem sessão pede login', (tester) async {
    await pump(tester, trial, signedIn: false);
    expect(find.text('Entre na sua conta'), findsOneWidget);
  });

  testWidgets('admin vê estado, prazos no fuso do negócio e vagas', (
    tester,
  ) async {
    final repo = await pump(tester, trial);

    expect(find.byType(StatusBadge), findsOneWidget);
    expect(find.text('TRIAL'), findsOneWidget);
    expect(find.text('Teste grátis'), findsOneWidget);
    expect(
      find.text('O teste termina em 14 dias, em 18/12/2026.'),
      findsOneWidget,
    );
    expect(find.textContaining('a partir de 21/12/2026'), findsOneWidget);
    expect(find.text('2/5'), findsOneWidget);
    // Build de teste não define TONIS_BILLING_UI: nada de preço e nem chamada ao catálogo.
    expect(find.text('Planos'), findsNothing);
    expect(find.textContaining(r'R$'), findsNothing);
    expect(repo.planCalls, 0);
  });

  testWidgets('carência marca o bloco e mostra a data de corte', (
    tester,
  ) async {
    await pump(
      tester,
      SubscriptionView.admin(
        displayStatus: DisplayStatus.grace,
        accessMode: AccessMode.full,
        planCode: 'USERS_10',
        cycle: BillingCycle.monthly,
        cutoffAt: DateTime.parse('2026-12-09T10:00:00-03:00'),
        seats: const Seats(used: 4, limit: 10),
      ),
    );
    expect(find.text('CARÊNCIA'), findsOneWidget);
    expect(find.text('10 usuários · mensal'), findsOneWidget);
    expect(
      find.text('A partir de 09/12/2026, o app fica somente leitura.'),
      findsOneWidget,
    );
  });

  testWidgets('vendedor com pendência vê só o aviso para o admin', (
    tester,
  ) async {
    await pump(
      tester,
      SubscriptionView.neutral(
        accessMode: AccessMode.full,
        attentionRequired: true,
        cutoffAt: DateTime.parse('2026-12-09T10:00:00-03:00'),
      ),
    );
    expect(find.text('Há uma pendência na assinatura'), findsOneWidget);
    expect(find.text('O acesso muda em 09/12/2026.'), findsOneWidget);
    expect(find.byType(StatusBadge), findsNothing);
    expect(find.text('Gerenciar equipe'), findsNothing);
  });

  testWidgets('vendedor sem pendência', (tester) async {
    await pump(
      tester,
      const SubscriptionView.neutral(
        accessMode: AccessMode.full,
        attentionRequired: false,
      ),
    );
    expect(find.text('Assinatura em dia. Nada a fazer.'), findsOneWidget);
  });

  group('PlansSection', () {
    Future<FakeSubscriptionRepository> pumpPlans(
      WidgetTester tester,
      BillingSurface surface,
    ) async {
      final repo = FakeSubscriptionRepository(
        trial,
        offers: [_offer(3, 14970), _offer(5, 24950)],
      );
      await pumpPage(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: PlansSection(
              view: (trial as AdminSubscriptionView).copyWith(
                planCode: 'USERS_5',
                seats: const Seats(used: 4, limit: 5),
              ),
              now: _now,
            ),
          ),
        ),
        overrides: [
          subscriptionRepositoryProvider.overrideWithValue(repo),
          billingSurfaceProvider.overrideWithValue(surface),
        ],
      );
      return repo;
    }

    testWidgets(
      'mostra preços do servidor, economia anual e plano que não cabe',
      (tester) async {
        await pumpPlans(tester, BillingSurface.portal);

        expect(find.text('Planos'), findsOneWidget);
        expect(find.text(const Money.cents(14970).format()), findsOneWidget);
        expect(find.text('Plano atual'), findsOneWidget);
        expect(find.text('Não cabe: 4 vagas em uso.'), findsOneWidget);

        await tester.tap(find.text('Anual'));
        await tester.pumpAndSettle();
        expect(find.text(const Money.cents(149700).format()), findsOneWidget);
        expect(
          find.text('Economize ${const Money.cents(29940).format()} no ano'),
          findsOneWidget,
        );
      },
    );

    testWidgets('infoOnly não mostra nada nem chama o catálogo', (
      tester,
    ) async {
      final repo = await pumpPlans(tester, BillingSurface.infoOnly);
      expect(find.text('Planos'), findsNothing);
      expect(repo.planCalls, 0);
    });
  });
}
