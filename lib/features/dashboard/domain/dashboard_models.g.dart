// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SalesTotal _$SalesTotalFromJson(Map<String, dynamic> json) => _SalesTotal(
  count: (json['count'] as num).toInt(),
  amount: const MoneyJsonConverter().fromJson(
    json['amount'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SalesTotalToJson(_SalesTotal instance) =>
    <String, dynamic>{
      'count': instance.count,
      'amount': const MoneyJsonConverter().toJson(instance.amount),
    };

_ClosedOpportunities _$ClosedOpportunitiesFromJson(Map<String, dynamic> json) =>
    _ClosedOpportunities(
      wonCount: (json['wonCount'] as num).toInt(),
      wonEstimated: const MoneyJsonConverter().fromJson(
        json['wonEstimated'] as Map<String, dynamic>,
      ),
      lostCount: (json['lostCount'] as num).toInt(),
      lostEstimated: const MoneyJsonConverter().fromJson(
        json['lostEstimated'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ClosedOpportunitiesToJson(
  _ClosedOpportunities instance,
) => <String, dynamic>{
  'wonCount': instance.wonCount,
  'wonEstimated': const MoneyJsonConverter().toJson(instance.wonEstimated),
  'lostCount': instance.lostCount,
  'lostEstimated': const MoneyJsonConverter().toJson(instance.lostEstimated),
};

_StageLoad _$StageLoadFromJson(Map<String, dynamic> json) => _StageLoad(
  stageId: json['stageId'] as String,
  name: json['name'] as String,
  count: (json['count'] as num).toInt(),
  estimated: const MoneyJsonConverter().fromJson(
    json['estimated'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$StageLoadToJson(_StageLoad instance) =>
    <String, dynamic>{
      'stageId': instance.stageId,
      'name': instance.name,
      'count': instance.count,
      'estimated': const MoneyJsonConverter().toJson(instance.estimated),
    };

_CommissionTotals _$CommissionTotalsFromJson(Map<String, dynamic> json) =>
    _CommissionTotals(
      pending: const MoneyJsonConverter().fromJson(
        json['pending'] as Map<String, dynamic>,
      ),
      approved: const MoneyJsonConverter().fromJson(
        json['approved'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CommissionTotalsToJson(_CommissionTotals instance) =>
    <String, dynamic>{
      'pending': const MoneyJsonConverter().toJson(instance.pending),
      'approved': const MoneyJsonConverter().toJson(instance.approved),
    };

_GoalProgress _$GoalProgressFromJson(Map<String, dynamic> json) =>
    _GoalProgress(
      target: _$JsonConverterFromJson<Map<String, dynamic>, Money>(
        json['target'],
        const MoneyJsonConverter().fromJson,
      ),
      achieved: const MoneyJsonConverter().fromJson(
        json['achieved'] as Map<String, dynamic>,
      ),
      percent: (json['percent'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GoalProgressToJson(_GoalProgress instance) =>
    <String, dynamic>{
      'target': _$JsonConverterToJson<Map<String, dynamic>, Money>(
        instance.target,
        const MoneyJsonConverter().toJson,
      ),
      'achieved': const MoneyJsonConverter().toJson(instance.achieved),
      'percent': instance.percent,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

_RankEntry _$RankEntryFromJson(Map<String, dynamic> json) => _RankEntry(
  position: (json['position'] as num).toInt(),
  memberId: json['memberId'] as String,
  name: json['name'] as String,
  count: (json['count'] as num).toInt(),
  amount: const MoneyJsonConverter().fromJson(
    json['amount'] as Map<String, dynamic>,
  ),
  target: _$JsonConverterFromJson<Map<String, dynamic>, Money>(
    json['target'],
    const MoneyJsonConverter().fromJson,
  ),
  percent: (json['percent'] as num?)?.toInt(),
);

Map<String, dynamic> _$RankEntryToJson(_RankEntry instance) =>
    <String, dynamic>{
      'position': instance.position,
      'memberId': instance.memberId,
      'name': instance.name,
      'count': instance.count,
      'amount': const MoneyJsonConverter().toJson(instance.amount),
      'target': _$JsonConverterToJson<Map<String, dynamic>, Money>(
        instance.target,
        const MoneyJsonConverter().toJson,
      ),
      'percent': instance.percent,
    };

_Dashboard _$DashboardFromJson(Map<String, dynamic> json) => _Dashboard(
  month: json['month'] as String,
  scope: $enumDecode(
    _$DashboardScopeEnumMap,
    json['scope'],
    unknownValue: DashboardScope.self,
  ),
  sales: SalesTotal.fromJson(json['sales'] as Map<String, dynamic>),
  previousMonth: SalesTotal.fromJson(
    json['previousMonth'] as Map<String, dynamic>,
  ),
  opportunitiesClosed: ClosedOpportunities.fromJson(
    json['opportunitiesClosed'] as Map<String, dynamic>,
  ),
  openByStage: (json['openByStage'] as List<dynamic>)
      .map((e) => StageLoad.fromJson(e as Map<String, dynamic>))
      .toList(),
  commission: CommissionTotals.fromJson(
    json['commission'] as Map<String, dynamic>,
  ),
  goalsEnabled: json['goalsEnabled'] as bool,
  goal: json['goal'] == null
      ? null
      : GoalProgress.fromJson(json['goal'] as Map<String, dynamic>),
  ranking: (json['ranking'] as List<dynamic>)
      .map((e) => RankEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DashboardToJson(_Dashboard instance) =>
    <String, dynamic>{
      'month': instance.month,
      'scope': _$DashboardScopeEnumMap[instance.scope]!,
      'sales': instance.sales,
      'previousMonth': instance.previousMonth,
      'opportunitiesClosed': instance.opportunitiesClosed,
      'openByStage': instance.openByStage,
      'commission': instance.commission,
      'goalsEnabled': instance.goalsEnabled,
      'goal': instance.goal,
      'ranking': instance.ranking,
    };

const _$DashboardScopeEnumMap = {
  DashboardScope.self: 'SELF',
  DashboardScope.org: 'ORG',
};

_MemberGoal _$MemberGoalFromJson(Map<String, dynamic> json) => _MemberGoal(
  memberId: json['memberId'] as String,
  name: json['name'] as String,
  role: json['role'] as String,
  target: _$JsonConverterFromJson<Map<String, dynamic>, Money>(
    json['target'],
    const MoneyJsonConverter().fromJson,
  ),
  achieved: const MoneyJsonConverter().fromJson(
    json['achieved'] as Map<String, dynamic>,
  ),
  percent: (json['percent'] as num?)?.toInt(),
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$MemberGoalToJson(_MemberGoal instance) =>
    <String, dynamic>{
      'memberId': instance.memberId,
      'name': instance.name,
      'role': instance.role,
      'target': _$JsonConverterToJson<Map<String, dynamic>, Money>(
        instance.target,
        const MoneyJsonConverter().toJson,
      ),
      'achieved': const MoneyJsonConverter().toJson(instance.achieved),
      'percent': instance.percent,
      'version': instance.version,
    };

_Goals _$GoalsFromJson(Map<String, dynamic> json) => _Goals(
  month: json['month'] as String,
  enabled: json['enabled'] as bool,
  editable: json['editable'] as bool,
  goals: (json['goals'] as List<dynamic>)
      .map((e) => MemberGoal.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GoalsToJson(_Goals instance) => <String, dynamic>{
  'month': instance.month,
  'enabled': instance.enabled,
  'editable': instance.editable,
  'goals': instance.goals,
};
