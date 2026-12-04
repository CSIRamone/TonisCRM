// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminSubscriptionView _$AdminSubscriptionViewFromJson(
  Map<String, dynamic> json,
) => AdminSubscriptionView(
  displayStatus: $enumDecode(
    _$DisplayStatusEnumMap,
    json['displayStatus'],
    unknownValue: DisplayStatus.suspended,
  ),
  accessMode: $enumDecode(
    _$AccessModeEnumMap,
    json['accessMode'],
    unknownValue: AccessMode.none,
  ),
  planCode: json['planCode'] as String,
  cycle: $enumDecodeNullable(_$BillingCycleEnumMap, json['cycle']),
  trialEndsAt: json['trialEndsAt'] == null
      ? null
      : DateTime.parse(json['trialEndsAt'] as String),
  currentPeriodEnd: json['currentPeriodEnd'] == null
      ? null
      : DateTime.parse(json['currentPeriodEnd'] as String),
  cutoffAt: json['cutoffAt'] == null
      ? null
      : DateTime.parse(json['cutoffAt'] as String),
  cancelAtPeriodEnd: json['cancelAtPeriodEnd'] as bool? ?? false,
  seats: Seats.fromJson(json['seats'] as Map<String, dynamic>),
  $type: json['view'] as String?,
);

Map<String, dynamic> _$AdminSubscriptionViewToJson(
  AdminSubscriptionView instance,
) => <String, dynamic>{
  'displayStatus': _$DisplayStatusEnumMap[instance.displayStatus]!,
  'accessMode': _$AccessModeEnumMap[instance.accessMode]!,
  'planCode': instance.planCode,
  'cycle': _$BillingCycleEnumMap[instance.cycle],
  'trialEndsAt': instance.trialEndsAt?.toIso8601String(),
  'currentPeriodEnd': instance.currentPeriodEnd?.toIso8601String(),
  'cutoffAt': instance.cutoffAt?.toIso8601String(),
  'cancelAtPeriodEnd': instance.cancelAtPeriodEnd,
  'seats': instance.seats,
  'view': instance.$type,
};

const _$DisplayStatusEnumMap = {
  DisplayStatus.trialing: 'TRIALING',
  DisplayStatus.active: 'ACTIVE',
  DisplayStatus.expiring: 'EXPIRING',
  DisplayStatus.grace: 'GRACE',
  DisplayStatus.suspended: 'SUSPENDED',
  DisplayStatus.canceled: 'CANCELED',
};

const _$AccessModeEnumMap = {
  AccessMode.full: 'FULL',
  AccessMode.readOnly: 'READ_ONLY',
  AccessMode.none: 'NONE',
};

const _$BillingCycleEnumMap = {
  BillingCycle.monthly: 'MONTHLY',
  BillingCycle.annual: 'ANNUAL',
};

NeutralSubscriptionView _$NeutralSubscriptionViewFromJson(
  Map<String, dynamic> json,
) => NeutralSubscriptionView(
  accessMode: $enumDecode(
    _$AccessModeEnumMap,
    json['accessMode'],
    unknownValue: AccessMode.none,
  ),
  attentionRequired: json['attentionRequired'] as bool? ?? true,
  cutoffAt: json['cutoffAt'] == null
      ? null
      : DateTime.parse(json['cutoffAt'] as String),
  $type: json['view'] as String?,
);

Map<String, dynamic> _$NeutralSubscriptionViewToJson(
  NeutralSubscriptionView instance,
) => <String, dynamic>{
  'accessMode': _$AccessModeEnumMap[instance.accessMode]!,
  'attentionRequired': instance.attentionRequired,
  'cutoffAt': instance.cutoffAt?.toIso8601String(),
  'view': instance.$type,
};
