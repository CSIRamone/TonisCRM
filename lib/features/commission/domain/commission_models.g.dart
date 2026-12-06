// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commission_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrgSettings _$OrgSettingsFromJson(Map<String, dynamic> json) => _OrgSettings(
  version: (json['version'] as num).toInt(),
  segment: $enumDecode(
    _$SegmentEnumMap,
    json['segment'],
    unknownValue: Segment.both,
  ),
  commissionBase: $enumDecode(
    _$CommissionBaseEnumMap,
    json['commissionBase'],
    unknownValue: CommissionBase.gross,
  ),
  defaultCommissionBps: (json['defaultCommissionBps'] as num).toInt(),
  goalsEnabled: json['goalsEnabled'] as bool,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$OrgSettingsToJson(_OrgSettings instance) =>
    <String, dynamic>{
      'version': instance.version,
      'segment': _$SegmentEnumMap[instance.segment]!,
      'commissionBase': _$CommissionBaseEnumMap[instance.commissionBase]!,
      'defaultCommissionBps': instance.defaultCommissionBps,
      'goalsEnabled': instance.goalsEnabled,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$SegmentEnumMap = {
  Segment.b2b: 'B2B',
  Segment.b2c: 'B2C',
  Segment.both: 'BOTH',
};

const _$CommissionBaseEnumMap = {
  CommissionBase.gross: 'GROSS',
  CommissionBase.netOfDiscount: 'NET_OF_DISCOUNT',
};

_CommissionRule _$CommissionRuleFromJson(Map<String, dynamic> json) =>
    _CommissionRule(
      scope: $enumDecode(_$RuleScopeEnumMap, json['scope']),
      targetId: json['targetId'] as String,
      rateBps: (json['rateBps'] as num).toInt(),
      since: DateTime.parse(json['since'] as String),
    );

Map<String, dynamic> _$CommissionRuleToJson(_CommissionRule instance) =>
    <String, dynamic>{
      'scope': _$RuleScopeEnumMap[instance.scope]!,
      'targetId': instance.targetId,
      'rateBps': instance.rateBps,
      'since': instance.since.toIso8601String(),
    };

const _$RuleScopeEnumMap = {
  RuleScope.seller: 'SELLER',
  RuleScope.customer: 'CUSTOMER',
};

_CommissionEntry _$CommissionEntryFromJson(Map<String, dynamic> json) =>
    _CommissionEntry(
      commissionId: json['commissionId'] as String,
      saleId: json['saleId'] as String,
      sellerId: json['sellerId'] as String,
      customerId: json['customerId'] as String?,
      closedAt: DateTime.parse(json['closedAt'] as String),
      itemsGross: const MoneyJsonConverter().fromJson(
        json['itemsGross'] as Map<String, dynamic>,
      ),
      discount: const MoneyJsonConverter().fromJson(
        json['discount'] as Map<String, dynamic>,
      ),
      freight: const MoneyJsonConverter().fromJson(
        json['freight'] as Map<String, dynamic>,
      ),
      taxes: const MoneyJsonConverter().fromJson(
        json['taxes'] as Map<String, dynamic>,
      ),
      commissionBase: $enumDecode(
        _$CommissionBaseEnumMap,
        json['commissionBase'],
        unknownValue: CommissionBase.gross,
      ),
      base: const MoneyJsonConverter().fromJson(
        json['base'] as Map<String, dynamic>,
      ),
      ruleSource: $enumDecode(
        _$RuleSourceEnumMap,
        json['ruleSource'],
        unknownValue: RuleSource.standard,
      ),
      rateBps: (json['rateBps'] as num).toInt(),
      commission: const MoneyJsonConverter().fromJson(
        json['commission'] as Map<String, dynamic>,
      ),
      status: $enumDecode(
        _$CommissionStatusEnumMap,
        json['status'],
        unknownValue: CommissionStatus.approved,
      ),
      selfApproval: json['selfApproval'] as bool,
      firstApprovedBy: json['firstApprovedBy'] as String?,
      approvedBy: json['approvedBy'] as String?,
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
      rejectedBy: json['rejectedBy'] as String?,
      rejectReason: json['rejectReason'] as String?,
    );

Map<String, dynamic> _$CommissionEntryToJson(_CommissionEntry instance) =>
    <String, dynamic>{
      'commissionId': instance.commissionId,
      'saleId': instance.saleId,
      'sellerId': instance.sellerId,
      'customerId': instance.customerId,
      'closedAt': instance.closedAt.toIso8601String(),
      'itemsGross': const MoneyJsonConverter().toJson(instance.itemsGross),
      'discount': const MoneyJsonConverter().toJson(instance.discount),
      'freight': const MoneyJsonConverter().toJson(instance.freight),
      'taxes': const MoneyJsonConverter().toJson(instance.taxes),
      'commissionBase': _$CommissionBaseEnumMap[instance.commissionBase]!,
      'base': const MoneyJsonConverter().toJson(instance.base),
      'ruleSource': _$RuleSourceEnumMap[instance.ruleSource]!,
      'rateBps': instance.rateBps,
      'commission': const MoneyJsonConverter().toJson(instance.commission),
      'status': _$CommissionStatusEnumMap[instance.status]!,
      'selfApproval': instance.selfApproval,
      'firstApprovedBy': instance.firstApprovedBy,
      'approvedBy': instance.approvedBy,
      'approvedAt': instance.approvedAt?.toIso8601String(),
      'rejectedBy': instance.rejectedBy,
      'rejectReason': instance.rejectReason,
    };

const _$RuleSourceEnumMap = {
  RuleSource.customer: 'CUSTOMER',
  RuleSource.seller: 'SELLER',
  RuleSource.standard: 'DEFAULT',
};

const _$CommissionStatusEnumMap = {
  CommissionStatus.pending: 'PENDING',
  CommissionStatus.awaitingSecondApproval: 'AWAITING_SECOND_APPROVAL',
  CommissionStatus.approved: 'APPROVED',
  CommissionStatus.rejected: 'REJECTED',
  CommissionStatus.canceled: 'CANCELED',
};
