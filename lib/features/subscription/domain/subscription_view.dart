import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/design_system/status_badge.dart' as ds;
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
    DateTime? currentPeriodEnd,
    DateTime? cutoffAt,
    @Default(false) bool cancelAtPeriodEnd,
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
