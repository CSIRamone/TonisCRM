import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/meta/domain/client_config.dart';

void main() {
  test('lê a resposta real da API (contrato ClientConfig)', () {
    final config = ClientConfig.fromJson({
      'platform': 'ios',
      'minSupportedVersion': '0.1.0',
      'latestVersion': null,
      'updateRequired': true,
      'updateUrl': null,
      'billingSurface': 'infoOnly',
      'serverTime': '2026-12-04T15:59:35.248455-03:00',
    });
    expect(config.updateRequired, isTrue);
    expect(config.billingSurface, BillingSurface.infoOnly);
    expect(
      config.serverTime.toUtc(),
      DateTime.utc(2026, 12, 4, 18, 59, 35, 248, 455),
    );
  });

  test('valor novo de billingSurface vira infoOnly', () {
    final config = ClientConfig.fromJson({
      'platform': 'android',
      'minSupportedVersion': '0.1.0',
      'updateRequired': false,
      'billingSurface': 'novoValor',
      'serverTime': '2026-12-04T15:59:35-03:00',
    });
    expect(config.billingSurface, BillingSurface.infoOnly);
  });
}
