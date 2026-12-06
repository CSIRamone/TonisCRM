import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';

part 'dashboard_models.freezed.dart';
part 'dashboard_models.g.dart';

/// Mês do painel (`AAAA-MM` no contrato).
@immutable
final class Month implements Comparable<Month> {
  const Month(this.year, this.month);

  factory Month.of(DateTime d) => Month(d.year, d.month);

  factory Month.parse(String s) {
    final p = s.split('-');
    return Month(int.parse(p[0]), int.parse(p[1]));
  }

  final int year;
  final int month;

  Month shift(int months) {
    final i = year * 12 + (month - 1) + months;
    return Month(i ~/ 12, i % 12 + 1);
  }

  String get wire => '$year-${month.toString().padLeft(2, '0')}';

  @override
  int compareTo(Month other) =>
      (year * 12 + month).compareTo(other.year * 12 + other.month);

  @override
  bool operator ==(Object other) =>
      other is Month && other.year == year && other.month == month;

  @override
  int get hashCode => Object.hash(year, month);

  @override
  String toString() => wire;
}

@freezed
abstract class SalesTotal with _$SalesTotal {
  const factory SalesTotal({
    required int count,
    @MoneyJsonConverter() required Money amount,
  }) = _SalesTotal;

  factory SalesTotal.fromJson(Map<String, dynamic> json) =>
      _$SalesTotalFromJson(json);
}

@freezed
abstract class ClosedOpportunities with _$ClosedOpportunities {
  const factory ClosedOpportunities({
    required int wonCount,
    @MoneyJsonConverter() required Money wonEstimated,
    required int lostCount,
    @MoneyJsonConverter() required Money lostEstimated,
  }) = _ClosedOpportunities;

  factory ClosedOpportunities.fromJson(Map<String, dynamic> json) =>
      _$ClosedOpportunitiesFromJson(json);
}

@freezed
abstract class StageLoad with _$StageLoad {
  const factory StageLoad({
    required String stageId,
    required String name,
    required int count,
    @MoneyJsonConverter() required Money estimated,
  }) = _StageLoad;

  factory StageLoad.fromJson(Map<String, dynamic> json) =>
      _$StageLoadFromJson(json);
}

@freezed
abstract class CommissionTotals with _$CommissionTotals {
  const factory CommissionTotals({
    @MoneyJsonConverter() required Money pending,
    @MoneyJsonConverter() required Money approved,
  }) = _CommissionTotals;

  factory CommissionTotals.fromJson(Map<String, dynamic> json) =>
      _$CommissionTotalsFromJson(json);
}

@freezed
abstract class GoalProgress with _$GoalProgress {
  const factory GoalProgress({
    @MoneyJsonConverter() Money? target,
    @MoneyJsonConverter() required Money achieved,
    int? percent,
  }) = _GoalProgress;

  factory GoalProgress.fromJson(Map<String, dynamic> json) =>
      _$GoalProgressFromJson(json);
}

@freezed
abstract class RankEntry with _$RankEntry {
  const factory RankEntry({
    required int position,
    required String memberId,
    required String name,
    required int count,
    @MoneyJsonConverter() required Money amount,
    @MoneyJsonConverter() Money? target,
    int? percent,
  }) = _RankEntry;

  factory RankEntry.fromJson(Map<String, dynamic> json) =>
      _$RankEntryFromJson(json);
}

enum DashboardScope {
  @JsonValue('SELF')
  self,
  @JsonValue('ORG')
  org,
}

/// Painel do mês, agregado no servidor (o app só exibe).
@freezed
abstract class Dashboard with _$Dashboard {
  const factory Dashboard({
    required String month,
    @JsonKey(unknownEnumValue: DashboardScope.self)
    required DashboardScope scope,
    required SalesTotal sales,
    required SalesTotal previousMonth,
    required ClosedOpportunities opportunitiesClosed,
    required List<StageLoad> openByStage,
    required CommissionTotals commission,
    required bool goalsEnabled,
    GoalProgress? goal,
    required List<RankEntry> ranking,
  }) = _Dashboard;

  factory Dashboard.fromJson(Map<String, dynamic> json) =>
      _$DashboardFromJson(json);
}

@freezed
abstract class MemberGoal with _$MemberGoal {
  const factory MemberGoal({
    required String memberId,
    required String name,
    required String role,
    @MoneyJsonConverter() Money? target,
    @MoneyJsonConverter() required Money achieved,
    int? percent,
    required int version,
  }) = _MemberGoal;

  factory MemberGoal.fromJson(Map<String, dynamic> json) =>
      _$MemberGoalFromJson(json);
}

@freezed
abstract class Goals with _$Goals {
  const factory Goals({
    required String month,
    required bool enabled,
    required bool editable,
    required List<MemberGoal> goals,
  }) = _Goals;

  factory Goals.fromJson(Map<String, dynamic> json) => _$GoalsFromJson(json);
}
