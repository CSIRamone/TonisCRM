@Tags(['live'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/meta/data/client_config_repository.dart';
import 'package:tonis_crm/core/meta/domain/client_platform.dart';
import 'package:tonis_crm/core/network/api_client.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/features/subscription/data/subscription_repository.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';

/// Teste contra a API real. Só roda com `TONIS_LIVE_API` definida, ex.:
/// `TONIS_LIVE_API=http://localhost:8080 flutter test test/live`
void main() {
  final base = Platform.environment['TONIS_LIVE_API'];
  final skip = base == null ? 'defina TONIS_LIVE_API para rodar' : null;

  late ApiClient api;
  setUp(() {
    api = ApiClient(baseUrl: Uri.parse(base!), httpClient: http.Client());
  });

  test(
    'client-config do iOS é sempre infoOnly e pede atualização de versão antiga',
    () async {
      final config = await ClientConfigRepository(
        api,
      ).fetch(platform: ClientPlatform.ios, appVersion: '0.0.1');
      expect(config.platform, 'ios');
      expect(config.billingSurface, BillingSurface.infoOnly);
      expect(config.updateRequired, isTrue);
      expect(config.updateUrl, isNull);
    },
    skip: skip,
  );

  test('web recebe o portal', () async {
    final config = await ClientConfigRepository(
      api,
    ).fetch(platform: ClientPlatform.web);
    expect(config.billingSurface, BillingSurface.portal);
    expect(config.updateRequired, isFalse);
  }, skip: skip);

  test('erro do servidor chega como ApiProblem', () async {
    await expectLater(
      api.getJson('/v1/meta/client-config', query: {'platform': 'windows'}),
      throwsA(
        isA<ApiProblem>().having((p) => p.code, 'code', 'platform-invalid'),
      ),
    );
  }, skip: skip);

  test('rota protegida sem token não vira sucesso', () async {
    await expectLater(
      api.getJson('/v1/qualquer'),
      throwsA(isA<ApiException>()),
    );
  }, skip: skip);

  test('catálogo público lê os planos do seed', () async {
    final plans = await SubscriptionRepository(api).plans();
    expect(plans.map((p) => p.seatLimit), [3, 5, 10, 15, 20]);
    for (final p in plans) {
      expect(p.priceFor(BillingCycle.monthly), isNotNull);
      expect(p.priceFor(BillingCycle.annual), isNotNull);
    }
  }, skip: skip);

  test('assinatura e equipe sem token pedem login', () async {
    for (final path in ['/v1/subscription', '/v1/team']) {
      await expectLater(
        api.getJson(path),
        throwsA(
          isA<ApiProblem>().having((p) => p.code, 'code', 'unauthenticated'),
        ),
      );
    }
  }, skip: skip);
}
