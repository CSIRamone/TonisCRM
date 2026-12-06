import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';

part 'pipeline_models.freezed.dart';
part 'pipeline_models.g.dart';

@freezed
abstract class PipelineStage with _$PipelineStage {
  const factory PipelineStage({
    required String stageId,
    required String name,
    required int position,
  }) = _PipelineStage;

  factory PipelineStage.fromJson(Map<String, dynamic> json) =>
      _$PipelineStageFromJson(json);
}

enum OpportunityStatus {
  @JsonValue('OPEN')
  open('EM ABERTO', 'Em aberto'),
  @JsonValue('WON')
  won('GANHA', 'Ganhas'),
  @JsonValue('LOST')
  lost('PERDIDA', 'Perdidas');

  const OpportunityStatus(this.label, this.filterLabel);

  final String label;
  final String filterLabel;

  String get wire => switch (this) {
    open => 'OPEN',
    won => 'WON',
    lost => 'LOST',
  };
}

enum LostReason {
  @JsonValue('PRICE')
  price('Preço'),
  @JsonValue('COMPETITOR')
  competitor('Concorrente'),
  @JsonValue('NO_BUDGET')
  noBudget('Sem orçamento'),
  @JsonValue('NO_RESPONSE')
  noResponse('Sem resposta'),
  @JsonValue('TIMING')
  timing('Não é o momento'),
  @JsonValue('OTHER')
  other('Outro');

  const LostReason(this.label);

  final String label;

  String get wire => switch (this) {
    price => 'PRICE',
    competitor => 'COMPETITOR',
    noBudget => 'NO_BUDGET',
    noResponse => 'NO_RESPONSE',
    timing => 'TIMING',
    other => 'OTHER',
  };
}

enum ActivityKind {
  @JsonValue('NOTE')
  note('Anotação', manual: true),
  @JsonValue('CALL')
  call('Ligação', manual: true),
  @JsonValue('VISIT')
  visit('Visita', manual: true),
  @JsonValue('EMAIL')
  email('E-mail', manual: true),
  @JsonValue('MEETING')
  meeting('Reunião', manual: true),
  @JsonValue('CREATED')
  created('Oportunidade criada'),
  @JsonValue('STAGE_CHANGED')
  stageChanged('Mudou de etapa'),
  @JsonValue('OWNER_CHANGED')
  ownerChanged('Mudou de responsável'),
  @JsonValue('WON')
  won('Ganha'),
  @JsonValue('LOST')
  lost('Perdida'),
  @JsonValue('REOPENED')
  reopened('Reaberta');

  const ActivityKind(this.label, {this.manual = false});

  final String label;
  final bool manual;

  String get wire => switch (this) {
    note => 'NOTE',
    call => 'CALL',
    visit => 'VISIT',
    email => 'EMAIL',
    meeting => 'MEETING',
    created => 'CREATED',
    stageChanged => 'STAGE_CHANGED',
    ownerChanged => 'OWNER_CHANGED',
    won => 'WON',
    lost => 'LOST',
    reopened => 'REOPENED',
  };
}

/// Cartão do quadro e linha da lista.
@freezed
abstract class OpportunitySummary with _$OpportunitySummary {
  const factory OpportunitySummary({
    required String opportunityId,
    required String customerId,
    String? customerName,
    required String ownerId,
    String? ownerName,
    required String stageId,
    required String title,
    @MoneyJsonConverter() required Money estimated,
    DateTime? expectedCloseDate,
    @JsonKey(unknownEnumValue: OpportunityStatus.open)
    required OpportunityStatus status,
    required DateTime updatedAt,
  }) = _OpportunitySummary;

  factory OpportunitySummary.fromJson(Map<String, dynamic> json) =>
      _$OpportunitySummaryFromJson(json);
}

@freezed
abstract class OpportunityActivity with _$OpportunityActivity {
  const factory OpportunityActivity({
    required String activityId,
    @JsonKey(unknownEnumValue: ActivityKind.note) required ActivityKind kind,
    String? body,
    @Default(false) bool redacted,
    String? fromStageName,
    String? toStageName,
    required String actorId,
    String? actorName,
    required DateTime createdAt,
  }) = _OpportunityActivity;

  factory OpportunityActivity.fromJson(Map<String, dynamic> json) =>
      _$OpportunityActivityFromJson(json);
}

@freezed
abstract class Opportunity with _$Opportunity {
  const factory Opportunity({
    required String opportunityId,
    required String customerId,
    String? customerName,
    required String ownerId,
    String? ownerName,
    required String stageId,
    String? stageName,
    required String title,
    @MoneyJsonConverter() required Money estimated,
    DateTime? expectedCloseDate,
    @JsonKey(unknownEnumValue: OpportunityStatus.open)
    required OpportunityStatus status,
    @JsonKey(unknownEnumValue: LostReason.other) LostReason? lostReason,
    String? lostNote,
    DateTime? closedAt,
    required int version,
    required DateTime createdAt,
    @Default(<OpportunityActivity>[]) List<OpportunityActivity> activities,
  }) = _Opportunity;

  factory Opportunity.fromJson(Map<String, dynamic> json) =>
      _$OpportunityFromJson(json);
}

final class BoardColumn {
  const BoardColumn({
    required this.stage,
    required this.count,
    required this.estimatedTotal,
    required this.opportunities,
  });

  factory BoardColumn.fromJson(Map<String, dynamic> json) => BoardColumn(
    stage: PipelineStage.fromJson(json['stage'] as Map<String, dynamic>),
    count: json['count'] as int,
    estimatedTotal: const MoneyJsonConverter().fromJson(
      json['estimatedTotal'] as Map<String, dynamic>,
    ),
    opportunities: [
      for (final o in json['opportunities'] as List<dynamic>)
        OpportunitySummary.fromJson(o as Map<String, dynamic>),
    ],
  );

  final PipelineStage stage;
  final int count;
  final Money estimatedTotal;
  final List<OpportunitySummary> opportunities;
}

final class PipelineBoard {
  const PipelineBoard({required this.columns, required this.truncated});

  factory PipelineBoard.fromJson(Map<String, dynamic> json) => PipelineBoard(
    columns: [
      for (final c in json['columns'] as List<dynamic>)
        BoardColumn.fromJson(c as Map<String, dynamic>),
    ],
    truncated: json['truncated'] as bool,
  );

  final List<BoardColumn> columns;
  final bool truncated;

  List<PipelineStage> get stages => [for (final c in columns) c.stage];
}

final class OpportunityPage {
  const OpportunityPage({required this.items, required this.hasMore});

  factory OpportunityPage.fromJson(Map<String, dynamic> json) =>
      OpportunityPage(
        items: [
          for (final o in json['items'] as List<dynamic>)
            OpportunitySummary.fromJson(o as Map<String, dynamic>),
        ],
        hasMore: json['hasMore'] as bool,
      );

  final List<OpportunitySummary> items;
  final bool hasMore;
}

/// Cadastro/edição. O valor estimado é previsão do vendedor (não é cobrado nem vira comissão).
final class OpportunityDraft {
  const OpportunityDraft({
    required this.customerId,
    required this.title,
    this.estimatedCents = 0,
    this.expectedCloseDate,
    this.stageId,
  });

  final String customerId;
  final String title;
  final int estimatedCents;
  final DateTime? expectedCloseDate;
  final String? stageId;

  static final _date = DateFormat('yyyy-MM-dd');

  Map<String, dynamic> toJson({int? version}) => {
    'customerId': customerId,
    'title': title,
    'estimatedCents': estimatedCents,
    'expectedCloseDate': ?(expectedCloseDate == null
        ? null
        : _date.format(expectedCloseDate!)),
    'stageId': ?stageId,
    'version': ?version,
  };
}
