import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';

/// O que esta build pode mostrar sobre cobrança (flag `billing.surface` do servidor).
enum BillingSurface {
  /// Portal completo de cobrança (só web).
  @JsonValue('portal')
  portal,

  /// Estado + botão que abre o navegador do sistema (Android, APK direto).
  @JsonValue('checkoutLink')
  checkoutLink,

  /// Só estado e data, sem preço, botão ou link. Padrão fail-closed.
  @JsonValue('infoOnly')
  infoOnly;

  static BillingSurface fromWire(String? value) => switch (value) {
    'portal' => portal,
    'checkoutLink' => checkoutLink,
    _ => infoOnly,
  };
}

/// UI de pagamento compilada nesta build.
///
/// Padrão `false` (fail-closed). Builds Android e web passam
/// `--dart-define=TONIS_BILLING_UI=true`; a build iOS **nunca** passa (Apple 2.5.19/3.1.1).
/// Por ser `const`, todo código protegido por `if (kBillingUiCompiled)` some da build iOS.
/// Não é segredo: `dart-define` nunca carrega segredos.
const bool kBillingUiCompiled = bool.fromEnvironment('TONIS_BILLING_UI');

/// Superfície efetiva: o menor privilégio entre o servidor, a plataforma e a build.
BillingSurface effectiveBillingSurface({
  required BillingSurface fromServer,
  required TargetPlatform platform,
  required bool isWeb,
  bool billingUiCompiled = kBillingUiCompiled,
}) {
  if (!billingUiCompiled) return BillingSurface.infoOnly;
  if (!isWeb && platform == TargetPlatform.iOS) return BillingSurface.infoOnly;
  return switch (fromServer) {
    BillingSurface.portal =>
      isWeb ? BillingSurface.portal : BillingSurface.infoOnly,
    BillingSurface.checkoutLink =>
      !isWeb && platform == TargetPlatform.android
          ? BillingSurface.checkoutLink
          : BillingSurface.infoOnly,
    BillingSurface.infoOnly => BillingSurface.infoOnly,
  };
}
