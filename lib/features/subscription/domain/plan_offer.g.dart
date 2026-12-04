// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_offer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlanPrice _$PlanPriceFromJson(Map<String, dynamic> json) => _PlanPrice(
  priceId: json['priceId'] as String,
  cycle: $enumDecode(_$BillingCycleEnumMap, json['cycle']),
  amount: const MoneyJsonConverter().fromJson(
    json['amount'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PlanPriceToJson(_PlanPrice instance) =>
    <String, dynamic>{
      'priceId': instance.priceId,
      'cycle': _$BillingCycleEnumMap[instance.cycle]!,
      'amount': const MoneyJsonConverter().toJson(instance.amount),
    };

const _$BillingCycleEnumMap = {
  BillingCycle.monthly: 'MONTHLY',
  BillingCycle.annual: 'ANNUAL',
};

_PlanOffer _$PlanOfferFromJson(Map<String, dynamic> json) => _PlanOffer(
  code: json['code'] as String,
  seatLimit: (json['seatLimit'] as num).toInt(),
  prices: (json['prices'] as List<dynamic>)
      .map((e) => PlanPrice.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PlanOfferToJson(_PlanOffer instance) =>
    <String, dynamic>{
      'code': instance.code,
      'seatLimit': instance.seatLimit,
      'prices': instance.prices,
    };
