import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/subscription/application/subscription_providers.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_alert.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/subscription/presentation/subscription_alert_banner.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

final _now = DateTime.utc(2026, 12, 6, 15);

AdminSubscriptionView _admin(
  DisplayStatus status, {
  DateTime? trialEndsAt,
  DateTime? periodEnd,
  DateTime? cutoff,
  bool cancelAtEnd = false,
}) =>
    SubscriptionView.admin(
          displayStatus: status,
          accessMode: status == DisplayStatus.suspended
              ? AccessMode.readOnly
              : AccessMode.full,
          planCode: 'USERS_5',
          trialEndsAt: trialEndsAt,
          currentPeriodEnd: periodEnd,
          cutoffAt: cutoff,
          cancelAtPeriodEnd: cancelAtEnd,
          seats: const Seats(used: 2, limit: 5),
        )
        as AdminSubscriptionView;

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  String? msg(SubscriptionView v) => SubscriptionAlert.of(v, _now)?.message;

  test('admin: prazos que os e-mails também avisam', () {
    expect(msg(_admin(DisplayStatus.active)), isNull);
    expect(
      msg(
        _admin(
          DisplayStatus.trialing,
          trialEndsAt: _now.add(const Duration(days: 5)),
        ),
      ),
      isNull,
    );
    expect(
      msg(
        _admin(
          DisplayStatus.trialing,
          trialEndsAt: _now.add(const Duration(days: 2, hours: 3)),
        ),
      ),
      startsWith('O teste grátis termina em 3 dias (08/12/2026)'),
    );
    expect(
      msg(
        _admin(
          DisplayStatus.expiring,
          periodEnd: _now.add(const Duration(hours: 20)),
        ),
      ),
      startsWith('A assinatura vence amanhã'),
    );
    expect(
      msg(
        _admin(
          DisplayStatus.expiring,
          periodEnd: _now.add(const Duration(days: 4)),
          cancelAtEnd: true,
        ),
      ),
      startsWith('A assinatura termina em 4 dias'),
    );
    final grace = SubscriptionAlert.of(
      _admin(DisplayStatus.grace, cutoff: DateTime.utc(2026, 12, 9, 15)),
      _now,
    )!;
    expect(grace.urgent, isTrue);
    expect(grace.message, contains('acesso total até 09/12/2026'));
    expect(msg(_admin(DisplayStatus.suspended)), contains('somente leitura'));
  });

  test('demais papéis: só que há pendência', () {
    expect(
      msg(
        const SubscriptionView.neutral(
          accessMode: AccessMode.full,
          attentionRequired: false,
        ),
      ),
      isNull,
    );
    expect(
      msg(const SubscriptionView.neutral(accessMode: AccessMode.full)),
      'Há uma pendência na assinatura da empresa. Avise um admin.',
    );
    expect(
      msg(const SubscriptionView.neutral(accessMode: AccessMode.readOnly)),
      contains('somente leitura'),
    );
  });

  testWidgets('banner aparece no início e some sem aviso', (tester) async {
    Future<void> pump(SubscriptionView view) async {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            subscriptionViewProvider.overrideWith((ref) async => view),
          ],
          child: MaterialApp(
            theme: ConcreteTheme.light(),
            home: Scaffold(body: SubscriptionAlertBanner(now: () => _now)),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await pump(_admin(DisplayStatus.suspended));
    expect(find.text('ASSINATURA'), findsOneWidget);
    await pump(_admin(DisplayStatus.active));
    expect(find.text('ASSINATURA'), findsNothing);
  });
}
