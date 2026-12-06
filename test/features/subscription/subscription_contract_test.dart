import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tonis_crm/core/design_system/status_badge.dart' as ds;
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_client.dart';
import 'package:tonis_crm/features/subscription/data/subscription_repository.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';

/// Respostas no formato exato do backend (tonis-crm-api, iteração 1).
SubscriptionRepository _repo(Object body) => SubscriptionRepository(
  ApiClient(
    baseUrl: Uri.parse('http://api.test'),
    httpClient: MockClient(
      (_) async => http.Response.bytes(
        utf8.encode(jsonEncode(body)),
        200,
        headers: {'content-type': 'application/json'},
      ),
    ),
  ),
);

void main() {
  test('visão admin', () async {
    final view = await _repo({
      'view': 'admin',
      'status': 'TRIALING',
      'displayStatus': 'TRIALING',
      'accessMode': 'FULL',
      'planCode': 'TRIAL',
      'cycle': null,
      'trialEndsAt': '2026-12-18T13:00:00Z',
      'currentPeriodEnd': null,
      'cutoffAt': '2026-12-21T13:00:00Z',
      'cancelAtPeriodEnd': false,
      'seats': {'used': 2, 'limit': 5},
    }).current();

    expect(view, isA<AdminSubscriptionView>());
    final admin = view as AdminSubscriptionView;
    expect(admin.displayStatus.badge, ds.SubscriptionStatus.trial);
    expect(admin.seats.used, 2);
    expect(admin.cutoffAt, DateTime.utc(2026, 12, 21, 13));
    expect(admin.cycle, isNull);
  });

  test('visão neutra não carrega dados de plano', () async {
    final view = await _repo({
      'view': 'neutral',
      'accessMode': 'READ_ONLY',
      'attentionRequired': true,
      'cutoffAt': null,
    }).current();
    expect(
      view,
      const SubscriptionView.neutral(
        accessMode: AccessMode.readOnly,
        attentionRequired: true,
      ),
    );
  });

  test('valores desconhecidos caem no lado seguro', () async {
    final view = await _repo({
      'view': 'admin',
      'displayStatus': 'NOVO',
      'accessMode': 'OUTRO',
      'planCode': 'USERS_5',
      'seats': {'used': 1, 'limit': 5},
    }).current();
    final admin = view as AdminSubscriptionView;
    expect(admin.accessMode, AccessMode.none);
    expect(admin.displayStatus, DisplayStatus.suspended);
  });

  test('catálogo com preços em centavos', () async {
    final plans = await _repo([
      {
        'code': 'USERS_3',
        'seatLimit': 3,
        'prices': [
          {
            'priceId': 'p1',
            'cycle': 'MONTHLY',
            'amount': {'amountCents': 14970, 'currency': 'BRL'},
          },
          {
            'priceId': 'p2',
            'cycle': 'ANNUAL',
            'amount': {'amountCents': 149700, 'currency': 'BRL'},
          },
        ],
      },
    ]).plans();

    expect(
      plans.single.priceFor(BillingCycle.monthly),
      const Money.cents(14970),
    );
    // 12 × 149,70 − 1.497,00 = 299,40
    expect(plans.single.annualSavings, const Money.cents(29940));
    expect(planLabel('USERS_3'), '3 usuários');
    expect(planLabel('TRIAL'), 'Teste grátis');
  });

  test('moeda diferente de BRL é recusada', () {
    expect(
      () => PlanPrice.fromJson({
        'priceId': 'p',
        'cycle': 'MONTHLY',
        'amount': {'amountCents': 100, 'currency': 'USD'},
      }),
      throwsFormatException,
    );
  });

  test('visão admin da iteração 7: cancelamento e preço contratado', () async {
    final view = await _repo({
      'view': 'admin',
      'status': 'ACTIVE',
      'displayStatus': 'ACTIVE',
      'accessMode': 'FULL',
      'planCode': 'USERS_5',
      'cycle': 'MONTHLY',
      'trialEndsAt': null,
      'currentPeriodStart': '2026-11-20T13:00:00Z',
      'currentPeriodEnd': '2026-12-20T13:00:00Z',
      'cutoffAt': '2026-12-20T13:00:00Z',
      'cancelAtPeriodEnd': true,
      'canceledAt': null,
      'purgeAfter': null,
      'contractedPrice': {'amountCents': 24950, 'currency': 'BRL'},
      'contractedPriceEndsAt': '2027-06-01T03:00:00Z',
      'seats': {'used': 4, 'limit': 5},
    }).current();
    final admin = view as AdminSubscriptionView;
    expect(admin.cancelAtPeriodEnd, isTrue);
    expect(admin.currentPeriodStart, DateTime.utc(2026, 11, 20, 13));
    expect(admin.contractedPrice, const Money.cents(24950));
    expect(admin.contractedPriceEndsAt, DateTime.utc(2027, 6, 1, 3));
  });
}
