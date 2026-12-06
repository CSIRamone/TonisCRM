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
  currentPeriodStart: json['currentPeriodStart'] == null
      ? null
      : DateTime.parse(json['currentPeriodStart'] as String),
  currentPeriodEnd: json['currentPeriodEnd'] == null
      ? null
      : DateTime.parse(json['currentPeriodEnd'] as String),
  cutoffAt: json['cutoffAt'] == null
      ? null
      : DateTime.parse(json['cutoffAt'] as String),
  cancelAtPeriodEnd: json['cancelAtPeriodEnd'] as bool? ?? false,
  canceledAt: json['canceledAt'] == null
      ? null
      : DateTime.parse(json['canceledAt'] as String),
  purgeAfter: json['purgeAfter'] == null
      ? null
      : DateTime.parse(json['purgeAfter'] as String),
  contractedPrice: _$JsonConverterFromJson<Map<String, dynamic>, Money>(
    json['contractedPrice'],
    const MoneyJsonConverter().fromJson,
  ),
  contractedPriceEndsAt: json['contractedPriceEndsAt'] == null
      ? null
      : DateTime.parse(json['contractedPriceEndsAt'] as String),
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
  'currentPeriodStart': instance.currentPeriodStart?.toIso8601String(),
  'currentPeriodEnd': instance.currentPeriodEnd?.toIso8601String(),
  'cutoffAt': instance.cutoffAt?.toIso8601String(),
  'cancelAtPeriodEnd': instance.cancelAtPeriodEnd,
  'canceledAt': instance.canceledAt?.toIso8601String(),
  'purgeAfter': instance.purgeAfter?.toIso8601String(),
  'contractedPrice': _$JsonConverterToJson<Map<String, dynamic>, Money>(
    instance.contractedPrice,
    const MoneyJsonConverter().toJson,
  ),
  'contractedPriceEndsAt': instance.contractedPriceEndsAt?.toIso8601String(),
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

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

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
