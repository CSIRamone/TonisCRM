// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Quote _$QuoteFromJson(Map<String, dynamic> json) => _Quote(
  quoteId: json['quoteId'] as String,
  planCode: json['planCode'] as String,
  cycle: $enumDecode(_$BillingCycleEnumMap, json['cycle']),
  amount: const MoneyJsonConverter().fromJson(
    json['amount'] as Map<String, dynamic>,
  ),
  expiresAt: DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$QuoteToJson(_Quote instance) => <String, dynamic>{
  'quoteId': instance.quoteId,
  'planCode': instance.planCode,
  'cycle': _$BillingCycleEnumMap[instance.cycle]!,
  'amount': const MoneyJsonConverter().toJson(instance.amount),
  'expiresAt': instance.expiresAt.toIso8601String(),
};

const _$BillingCycleEnumMap = {
  BillingCycle.monthly: 'MONTHLY',
  BillingCycle.annual: 'ANNUAL',
};

_PixData _$PixDataFromJson(Map<String, dynamic> json) => _PixData(
  qrCode: json['qrCode'] as String?,
  qrCodeBase64: json['qrCodeBase64'] as String?,
  ticketUrl: json['ticketUrl'] as String?,
);

Map<String, dynamic> _$PixDataToJson(_PixData instance) => <String, dynamic>{
  'qrCode': instance.qrCode,
  'qrCodeBase64': instance.qrCodeBase64,
  'ticketUrl': instance.ticketUrl,
};

_Invoice _$InvoiceFromJson(Map<String, dynamic> json) => _Invoice(
  invoiceId: json['invoiceId'] as String,
  number: (json['number'] as num).toInt(),
  status: $enumDecode(
    _$InvoiceStatusEnumMap,
    json['status'],
    unknownValue: InvoiceStatus.unknown,
  ),
  planCode: json['planCode'] as String,
  cycle: $enumDecode(_$BillingCycleEnumMap, json['cycle']),
  amount: const MoneyJsonConverter().fromJson(
    json['amount'] as Map<String, dynamic>,
  ),
  createdAt: DateTime.parse(json['createdAt'] as String),
  expiresAt: DateTime.parse(json['expiresAt'] as String),
  paidAt: json['paidAt'] == null
      ? null
      : DateTime.parse(json['paidAt'] as String),
  periodStart: json['periodStart'] == null
      ? null
      : DateTime.parse(json['periodStart'] as String),
  periodEnd: json['periodEnd'] == null
      ? null
      : DateTime.parse(json['periodEnd'] as String),
  pix: json['pix'] == null
      ? null
      : PixData.fromJson(json['pix'] as Map<String, dynamic>),
);

Map<String, dynamic> _$InvoiceToJson(_Invoice instance) => <String, dynamic>{
  'invoiceId': instance.invoiceId,
  'number': instance.number,
  'status': _$InvoiceStatusEnumMap[instance.status]!,
  'planCode': instance.planCode,
  'cycle': _$BillingCycleEnumMap[instance.cycle]!,
  'amount': const MoneyJsonConverter().toJson(instance.amount),
  'createdAt': instance.createdAt.toIso8601String(),
  'expiresAt': instance.expiresAt.toIso8601String(),
  'paidAt': instance.paidAt?.toIso8601String(),
  'periodStart': instance.periodStart?.toIso8601String(),
  'periodEnd': instance.periodEnd?.toIso8601String(),
  'pix': instance.pix,
};

const _$InvoiceStatusEnumMap = {
  InvoiceStatus.pendingGateway: 'PENDING_GATEWAY',
  InvoiceStatus.awaitingPayment: 'AWAITING_PAYMENT',
  InvoiceStatus.paid: 'PAID',
  InvoiceStatus.expired: 'EXPIRED',
  InvoiceStatus.canceled: 'CANCELED',
  InvoiceStatus.refunded: 'REFUNDED',
  InvoiceStatus.chargedBack: 'CHARGED_BACK',
  InvoiceStatus.divergent: 'DIVERGENT',
  InvoiceStatus.unknown: 'unknown',
};
