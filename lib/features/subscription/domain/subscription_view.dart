import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/design_system/status_badge.dart' as ds;
import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';
import '../../team/domain/team_view.dart';
import 'plan_offer.dart';

part 'subscription_view.freezed.dart';
part 'subscription_view.g.dart';

/// `SubscriptionDisplayStatus` do contrato. `expiring` ("a vencer") é derivado no servidor.
enum DisplayStatus {
  @JsonValue('TRIALING')
  trialing,
  @JsonValue('ACTIVE')
  active,
  @JsonValue('EXPIRING')
  expiring,
  @JsonValue('GRACE')
  grace,
  @JsonValue('SUSPENDED')
  suspended,
  @JsonValue('CANCELED')
  canceled;

  ds.SubscriptionStatus get badge => switch (this) {
    trialing => ds.SubscriptionStatus.trial,
    active => ds.SubscriptionStatus.active,
    expiring => ds.SubscriptionStatus.expiring,
    grace => ds.SubscriptionStatus.grace,
    suspended => ds.SubscriptionStatus.suspended,
    canceled => ds.SubscriptionStatus.canceled,
  };
}

/// FULL (tudo), READ_ONLY (suspensa), NONE (cancelada). Desconhecido = NONE (fail-closed).
enum AccessMode {
  @JsonValue('FULL')
  full,
  @JsonValue('READ_ONLY')
  readOnly,
  @JsonValue('NONE')
  none,
}

/// Espelho de `SubscriptionView` (oneOf com discriminador `view`).
///
/// Admins recebem tudo; os demais papéis só o necessário para avisar o admin.
@Freezed(unionKey: 'view', fallbackUnion: 'neutral')
sealed class SubscriptionView with _$SubscriptionView {
  @FreezedUnionValue('admin')
  const factory SubscriptionView.admin({
    @JsonKey(unknownEnumValue: DisplayStatus.suspended)
    required DisplayStatus displayStatus,
    @JsonKey(unknownEnumValue: AccessMode.none) required AccessMode accessMode,
    required String planCode,
    BillingCycle? cycle,
    DateTime? trialEndsAt,

    /// No futuro quando a renovação já foi paga antes do vencimento.
    DateTime? currentPeriodStart,
    DateTime? currentPeriodEnd,
    DateTime? cutoffAt,

    /// Cancelamento agendado para o fim do trial ou do período.
    @Default(false) bool cancelAtPeriodEnd,
    DateTime? canceledAt,

    /// Cancelada: os dados são apagados nesta data (reativar antes).
    DateTime? purgeAfter,

    /// Preço da versão contratada (grandfathering). Só aparece em UI de cobrança.
    @MoneyJsonConverter() Money? contractedPrice,

    /// Até quando vale o preço contratado depois de um reajuste (12 meses).
    DateTime? contractedPriceEndsAt,
    required Seats seats,
  }) = AdminSubscriptionView;

  @FreezedUnionValue('neutral')
  const factory SubscriptionView.neutral({
    @JsonKey(unknownEnumValue: AccessMode.none) required AccessMode accessMode,
    @Default(true) bool attentionRequired,
    DateTime? cutoffAt,
  }) = NeutralSubscriptionView;

  factory SubscriptionView.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionViewFromJson(json);
}
