// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Proration _$ProrationFromJson(Map<String, dynamic> json) => _Proration(
  remainingDays: (json['remainingDays'] as num).toInt(),
  periodDays: (json['periodDays'] as num).toInt(),
  periodEnd: DateTime.parse(json['periodEnd'] as String),
);

Map<String, dynamic> _$ProrationToJson(_Proration instance) =>
    <String, dynamic>{
      'remainingDays': instance.remainingDays,
      'periodDays': instance.periodDays,
      'periodEnd': instance.periodEnd.toIso8601String(),
    };

_Quote _$QuoteFromJson(Map<String, dynamic> json) => _Quote(
  quoteId: json['quoteId'] as String,
  kind:
      $enumDecodeNullable(
        _$ChargeKindEnumMap,
        json['kind'],
        unknownValue: ChargeKind.period,
      ) ??
      ChargeKind.period,
  planCode: json['planCode'] as String,
  cycle: $enumDecode(_$BillingCycleEnumMap, json['cycle']),
  amount: const MoneyJsonConverter().fromJson(
    json['amount'] as Map<String, dynamic>,
  ),
  expiresAt: DateTime.parse(json['expiresAt'] as String),
  proration: json['proration'] == null
      ? null
      : Proration.fromJson(json['proration'] as Map<String, dynamic>),
);

Map<String, dynamic> _$QuoteToJson(_Quote instance) => <String, dynamic>{
  'quoteId': instance.quoteId,
  'kind': _$ChargeKindEnumMap[instance.kind]!,
  'planCode': instance.planCode,
  'cycle': _$BillingCycleEnumMap[instance.cycle]!,
  'amount': const MoneyJsonConverter().toJson(instance.amount),
  'expiresAt': instance.expiresAt.toIso8601String(),
  'proration': instance.proration,
};

const _$ChargeKindEnumMap = {
  ChargeKind.period: 'PERIOD',
  ChargeKind.upgrade: 'UPGRADE',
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
  kind:
      $enumDecodeNullable(
        _$ChargeKindEnumMap,
        json['kind'],
        unknownValue: ChargeKind.period,
      ) ??
      ChargeKind.period,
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
  'kind': _$ChargeKindEnumMap[instance.kind]!,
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

_BillingProfile _$BillingProfileFromJson(Map<String, dynamic> json) =>
    _BillingProfile(
      legalName: json['legalName'] as String?,
      documentType: json['documentType'] as String?,
      document: json['document'] as String?,
      email: json['email'] as String?,
      postalCode: json['postalCode'] as String?,
      street: json['street'] as String?,
      streetNumber: json['streetNumber'] as String?,
      complement: json['complement'] as String?,
      district: json['district'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      version: (json['version'] as num?)?.toInt() ?? 0,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$BillingProfileToJson(_BillingProfile instance) =>
    <String, dynamic>{
      'legalName': instance.legalName,
      'documentType': instance.documentType,
      'document': instance.document,
      'email': instance.email,
      'postalCode': instance.postalCode,
      'street': instance.street,
      'streetNumber': instance.streetNumber,
      'complement': instance.complement,
      'district': instance.district,
      'city': instance.city,
      'state': instance.state,
      'version': instance.version,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
