import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';

void main() {
  test('valor desconhecido ou ausente vira infoOnly (fail-closed)', () {
    expect(BillingSurface.fromWire('somethingNew'), BillingSurface.infoOnly);
    expect(BillingSurface.fromWire(null), BillingSurface.infoOnly);
    expect(
      BillingSurface.fromWire('checkoutLink'),
      BillingSurface.checkoutLink,
    );
  });

  test('UI de pagamento não é compilada por padrão', () {
    expect(
      kBillingUiCompiled,
      isFalse,
      reason: 'testes rodam sem --dart-define=TONIS_BILLING_UI=true',
    );
  });

  BillingSurface eff(
    BillingSurface s,
    TargetPlatform p, {
    bool web = false,
    bool compiled = true,
  }) => effectiveBillingSurface(
    fromServer: s,
    platform: p,
    isWeb: web,
    billingUiCompiled: compiled,
  );

  test('iOS é sempre infoOnly', () {
    for (final s in BillingSurface.values) {
      expect(eff(s, TargetPlatform.iOS), BillingSurface.infoOnly);
    }
  });

  test('build sem UI de pagamento é sempre infoOnly', () {
    expect(
      eff(BillingSurface.checkoutLink, TargetPlatform.android, compiled: false),
      BillingSurface.infoOnly,
    );
    expect(
      eff(
        BillingSurface.portal,
        TargetPlatform.android,
        web: true,
        compiled: false,
      ),
      BillingSurface.infoOnly,
    );
  });

  test('Android aceita checkoutLink mas não portal', () {
    expect(
      eff(BillingSurface.checkoutLink, TargetPlatform.android),
      BillingSurface.checkoutLink,
    );
    expect(
      eff(BillingSurface.portal, TargetPlatform.android),
      BillingSurface.infoOnly,
    );
  });

  test('web aceita portal mas não checkoutLink', () {
    expect(
      eff(BillingSurface.portal, TargetPlatform.macOS, web: true),
      BillingSurface.portal,
    );
    expect(
      eff(BillingSurface.checkoutLink, TargetPlatform.android, web: true),
      BillingSurface.infoOnly,
    );
  });
}
