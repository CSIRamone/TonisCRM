// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pipeline_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PipelineStage _$PipelineStageFromJson(Map<String, dynamic> json) =>
    _PipelineStage(
      stageId: json['stageId'] as String,
      name: json['name'] as String,
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$PipelineStageToJson(_PipelineStage instance) =>
    <String, dynamic>{
      'stageId': instance.stageId,
      'name': instance.name,
      'position': instance.position,
    };

_OpportunitySummary _$OpportunitySummaryFromJson(Map<String, dynamic> json) =>
    _OpportunitySummary(
      opportunityId: json['opportunityId'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String?,
      ownerId: json['ownerId'] as String,
      ownerName: json['ownerName'] as String?,
      stageId: json['stageId'] as String,
      title: json['title'] as String,
      estimated: const MoneyJsonConverter().fromJson(
        json['estimated'] as Map<String, dynamic>,
      ),
      expectedCloseDate: json['expectedCloseDate'] == null
          ? null
          : DateTime.parse(json['expectedCloseDate'] as String),
      status: $enumDecode(
        _$OpportunityStatusEnumMap,
        json['status'],
        unknownValue: OpportunityStatus.open,
      ),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$OpportunitySummaryToJson(_OpportunitySummary instance) =>
    <String, dynamic>{
      'opportunityId': instance.opportunityId,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'ownerId': instance.ownerId,
      'ownerName': instance.ownerName,
      'stageId': instance.stageId,
      'title': instance.title,
      'estimated': const MoneyJsonConverter().toJson(instance.estimated),
      'expectedCloseDate': instance.expectedCloseDate?.toIso8601String(),
      'status': _$OpportunityStatusEnumMap[instance.status]!,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$OpportunityStatusEnumMap = {
  OpportunityStatus.open: 'OPEN',
  OpportunityStatus.won: 'WON',
  OpportunityStatus.lost: 'LOST',
};

_OpportunityActivity _$OpportunityActivityFromJson(Map<String, dynamic> json) =>
    _OpportunityActivity(
      activityId: json['activityId'] as String,
      kind: $enumDecode(
        _$ActivityKindEnumMap,
        json['kind'],
        unknownValue: ActivityKind.note,
      ),
      body: json['body'] as String?,
      redacted: json['redacted'] as bool? ?? false,
      fromStageName: json['fromStageName'] as String?,
      toStageName: json['toStageName'] as String?,
      actorId: json['actorId'] as String,
      actorName: json['actorName'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$OpportunityActivityToJson(
  _OpportunityActivity instance,
) => <String, dynamic>{
  'activityId': instance.activityId,
  'kind': _$ActivityKindEnumMap[instance.kind]!,
  'body': instance.body,
  'redacted': instance.redacted,
  'fromStageName': instance.fromStageName,
  'toStageName': instance.toStageName,
  'actorId': instance.actorId,
  'actorName': instance.actorName,
  'createdAt': instance.createdAt.toIso8601String(),
};

const _$ActivityKindEnumMap = {
  ActivityKind.note: 'NOTE',
  ActivityKind.call: 'CALL',
  ActivityKind.visit: 'VISIT',
  ActivityKind.email: 'EMAIL',
  ActivityKind.meeting: 'MEETING',
  ActivityKind.created: 'CREATED',
  ActivityKind.stageChanged: 'STAGE_CHANGED',
  ActivityKind.ownerChanged: 'OWNER_CHANGED',
  ActivityKind.won: 'WON',
  ActivityKind.lost: 'LOST',
  ActivityKind.reopened: 'REOPENED',
};

_Opportunity _$OpportunityFromJson(Map<String, dynamic> json) => _Opportunity(
  opportunityId: json['opportunityId'] as String,
  customerId: json['customerId'] as String,
  customerName: json['customerName'] as String?,
  ownerId: json['ownerId'] as String,
  ownerName: json['ownerName'] as String?,
  stageId: json['stageId'] as String,
  stageName: json['stageName'] as String?,
  title: json['title'] as String,
  estimated: const MoneyJsonConverter().fromJson(
    json['estimated'] as Map<String, dynamic>,
  ),
  expectedCloseDate: json['expectedCloseDate'] == null
      ? null
      : DateTime.parse(json['expectedCloseDate'] as String),
  status: $enumDecode(
    _$OpportunityStatusEnumMap,
    json['status'],
    unknownValue: OpportunityStatus.open,
  ),
  lostReason: $enumDecodeNullable(
    _$LostReasonEnumMap,
    json['lostReason'],
    unknownValue: LostReason.other,
  ),
  lostNote: json['lostNote'] as String?,
  closedAt: json['closedAt'] == null
      ? null
      : DateTime.parse(json['closedAt'] as String),
  version: (json['version'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  activities:
      (json['activities'] as List<dynamic>?)
          ?.map((e) => OpportunityActivity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OpportunityActivity>[],
);

Map<String, dynamic> _$OpportunityToJson(_Opportunity instance) =>
    <String, dynamic>{
      'opportunityId': instance.opportunityId,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'ownerId': instance.ownerId,
      'ownerName': instance.ownerName,
      'stageId': instance.stageId,
      'stageName': instance.stageName,
      'title': instance.title,
      'estimated': const MoneyJsonConverter().toJson(instance.estimated),
      'expectedCloseDate': instance.expectedCloseDate?.toIso8601String(),
      'status': _$OpportunityStatusEnumMap[instance.status]!,
      'lostReason': _$LostReasonEnumMap[instance.lostReason],
      'lostNote': instance.lostNote,
      'closedAt': instance.closedAt?.toIso8601String(),
      'version': instance.version,
      'createdAt': instance.createdAt.toIso8601String(),
      'activities': instance.activities,
    };

const _$LostReasonEnumMap = {
  LostReason.price: 'PRICE',
  LostReason.competitor: 'COMPETITOR',
  LostReason.noBudget: 'NO_BUDGET',
  LostReason.noResponse: 'NO_RESPONSE',
  LostReason.timing: 'TIMING',
  LostReason.other: 'OTHER',
};
