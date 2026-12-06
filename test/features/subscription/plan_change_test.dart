import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/billing/billing_surface_provider.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/features/subscription/application/subscription_providers.dart';
import 'package:tonis_crm/features/subscription/domain/plan_change.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/subscription/presentation/cancellation_section.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../fakes.dart';

final _now = DateTime.parse('2026-12-04T10:00:00-03:00');

PlanOffer _offer(int seats) => PlanOffer(
  code: 'USERS_$seats',
  seatLimit: seats,
  prices: [
    PlanPrice(
      priceId: 'm$seats',
      cycle: BillingCycle.monthly,
      amount: Money.cents(seats * 5000),
    ),
  ],
);

final _active = AdminSubscriptionView(
  displayStatus: DisplayStatus.active,
  accessMode: AccessMode.full,
  planCode: 'USERS_5',
  cycle: BillingCycle.monthly,
  currentPeriodStart: _now.subtract(const Duration(days: 10)),
  currentPeriodEnd: _now.add(const Duration(days: 20)),
  seats: const Seats(used: 4, limit: 5),
);

PlanAction _action(
  AdminSubscriptionView view,
  int seats, {
  BillingCycle cycle = BillingCycle.monthly,
}) => planAction(
  view: view,
  plan: _offer(seats),
  cycle: cycle,
  now: _now,
  currentSeatLimit: 5,
);

void main() {
  group('planAction (espelho da regra do servidor)', () {
    test('antes da janela: só upgrade no mesmo ciclo', () {
      expect(_action(_active, 10), PlanAction.upgrade);
      expect(_action(_active, 5), PlanAction.renewalTooEarly);
      expect(
        _action(_active, 10, cycle: BillingCycle.annual),
        PlanAction.waitRenewal,
      );
      expect(_action(_active, 3), PlanAction.doesNotFit);
    });

    test('plano menor que cabe espera a renovação', () {
      final fewer = _active.copyWith(seats: const Seats(used: 2, limit: 5));
      expect(_action(fewer, 3), PlanAction.waitRenewal);
    });

    test('janela de renovação aceita qualquer plano', () {
      final expiring = _active.copyWith(
        displayStatus: DisplayStatus.expiring,
        currentPeriodEnd: _now.add(const Duration(days: 5)),
      );
      expect(_action(expiring, 5), PlanAction.renew);
      expect(_action(expiring, 10), PlanAction.changeAtRenewal);
      expect(
        _action(expiring, 5, cycle: BillingCycle.annual),
        PlanAction.changeAtRenewal,
      );
    });

    test('renovação já paga, sem período, cancelada', () {
      final renewed = _active.copyWith(
        currentPeriodStart: _now.add(const Duration(days: 1)),
      );
      expect(_action(renewed, 10), PlanAction.renewalPaid);
      final grace = _active.copyWith(displayStatus: DisplayStatus.grace);
      expect(_action(grace, 10), PlanAction.pay);
      final canceled = _active.copyWith(displayStatus: DisplayStatus.canceled);
      expect(_action(canceled, 5), PlanAction.reactivate);
    });

    test('cancelar: só o titular, e em carência é na hora', () {
      expect(canCancel(_active, isOwner: true), isTrue);
      expect(canCancel(_active, isOwner: false), isFalse);
      expect(
        canCancel(_active.copyWith(cancelAtPeriodEnd: true), isOwner: true),
        isFalse,
      );
      expect(cancelIsImmediate(_active), isFalse);
      expect(
        cancelIsImmediate(_active.copyWith(displayStatus: DisplayStatus.grace)),
        isTrue,
      );
      expect(accessUntilIfCanceled(_active), _active.currentPeriodEnd);
    });
  });

  group('CancellationSection', () {
    late FakeAuthController auth;

    Future<FakeSubscriptionRepository> pump(
      WidgetTester tester,
      MemberRole role, {
      AdminSubscriptionView? view,
      BillingSurface surface = BillingSurface.portal,
    }) async {
      auth = FakeAuthController();
      final repo = FakeSubscriptionRepository(view ?? _active);
      await pumpPage(
        tester,
        Scaffold(
          body: Consumer(
            builder: (context, ref, _) =>
                switch (ref.watch(subscriptionViewProvider)) {
                  AsyncData(value: final AdminSubscriptionView v) =>
                    CancellationSection(view: v),
                  _ => const SizedBox.shrink(),
                },
          ),
        ),
        overrides: [
          subscriptionRepositoryProvider.overrideWithValue(repo),
          billingSurfaceProvider.overrideWithValue(surface),
          sessionControllerProvider.overrideWith(() => SignedIn('me')),
          meProvider.overrideWith((ref) async => fakeMe('me', role)),
          authControllerProvider.overrideWith(() => auth),
        ],
      );
      return repo;
    }

    testWidgets('titular cancela com motivo e MFA; depois pode retomar', (
      tester,
    ) async {
      final repo = await pump(tester, MemberRole.owner);
      repo.failNext.add(
        const ApiProblem(status: 401, code: 'step-up-required', title: ''),
      );
      await tester.tap(find.text('Cancelar assinatura'));
      await tester.pumpAndSettle();
      expect(find.textContaining('até 24/12/2026'), findsOneWidget);
      // Sem motivo, não confirma.
      await tester.tap(find.text('Confirmar cancelamento'));
      await tester.pumpAndSettle();
      expect(repo.calls, isEmpty);

      await tester.tap(find.text('Não estamos usando'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirmar cancelamento'));
      await tester.pumpAndSettle();
      expect(find.text('Confirme sua identidade'), findsOneWidget);
      await tester.enterText(find.byType(TextField), '123456');
      await tester.tap(find.text('Confirmar'));
      await tester.pumpAndSettle();

      expect(auth.stepUps, ['123456']);
      expect(repo.calls, ['cancel NOT_USING']);
      expect(find.text('Cancelamento agendado.'), findsOneWidget);
      expect(find.text('Retomar assinatura'), findsOneWidget);

      await tester.tap(find.text('Retomar assinatura'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['cancel NOT_USING', 'resume']);
      expect(find.text('Cancelar assinatura'), findsOneWidget);
    });

    testWidgets('admin não titular não vê cancelar, mas retoma', (
      tester,
    ) async {
      await pump(tester, MemberRole.admin);
      expect(find.text('Cancelar assinatura'), findsNothing);
    });

    testWidgets('admin retoma um cancelamento agendado', (tester) async {
      final repo = await pump(
        tester,
        MemberRole.admin,
        view: _active.copyWith(cancelAtPeriodEnd: true),
      );
      await tester.tap(find.text('Retomar assinatura'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['resume']);
    });

    testWidgets('carência avisa que o corte é imediato', (tester) async {
      await pump(
        tester,
        MemberRole.owner,
        view: _active.copyWith(displayStatus: DisplayStatus.grace),
      );
      expect(
        find.text(
          'Com o pagamento pendente, cancelar encerra o acesso na hora.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Cancelar assinatura'));
      await tester.pumpAndSettle();
      expect(find.textContaining('termina agora'), findsOneWidget);
    });

    testWidgets('infoOnly não mostra nada', (tester) async {
      await pump(tester, MemberRole.owner, surface: BillingSurface.infoOnly);
      expect(find.text('Cancelar assinatura'), findsNothing);
    });
  });
}
