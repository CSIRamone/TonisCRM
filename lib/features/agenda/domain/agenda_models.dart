import 'package:freezed_annotation/freezed_annotation.dart';

part 'agenda_models.freezed.dart';
part 'agenda_models.g.dart';

enum AgendaKind {
  @JsonValue('VISIT')
  visit('Visita'),
  @JsonValue('CALL')
  call('Ligação'),
  @JsonValue('MEETING')
  meeting('Reunião'),
  @JsonValue('TASK')
  task('Tarefa');

  const AgendaKind(this.label);

  final String label;

  String get wire => switch (this) {
    visit => 'VISIT',
    call => 'CALL',
    meeting => 'MEETING',
    task => 'TASK',
  };
}

enum AgendaStatus {
  @JsonValue('OPEN')
  open('EM ABERTO'),
  @JsonValue('DONE')
  done('CONCLUÍDO'),
  @JsonValue('CANCELED')
  canceled('CANCELADO');

  const AgendaStatus(this.label);

  final String label;
}

enum Frequency {
  daily('Todo dia', 'DAILY'),
  weekly('Toda semana', 'WEEKLY'),
  monthly('Todo mês', 'MONTHLY');

  const Frequency(this.label, this.wire);

  final String label;
  final String wire;
}

@freezed
abstract class AgendaCheckin with _$AgendaCheckin {
  const factory AgendaCheckin({
    required DateTime at,
    required double latitude,
    required double longitude,
    int? accuracyMeters,
  }) = _AgendaCheckin;

  factory AgendaCheckin.fromJson(Map<String, dynamic> json) =>
      _$AgendaCheckinFromJson(json);
}

@freezed
abstract class AgendaItem with _$AgendaItem {
  const factory AgendaItem({
    required String itemId,
    @JsonKey(unknownEnumValue: AgendaKind.task) required AgendaKind kind,
    required String title,
    String? notes,
    String? customerId,
    String? customerName,
    String? opportunityId,
    required String ownerId,
    String? ownerName,
    required DateTime startsAt,
    required int durationMinutes,
    int? remindMinutes,
    @JsonKey(unknownEnumValue: AgendaStatus.open) required AgendaStatus status,
    String? outcome,
    DateTime? doneAt,
    String? seriesId,
    AgendaCheckin? checkin,
    required int version,
  }) = _AgendaItem;

  factory AgendaItem.fromJson(Map<String, dynamic> json) =>
      _$AgendaItemFromJson(json);
}

/// Dados que já chegam preenchidos (ex. agendar a partir de uma oportunidade).
final class AgendaPrefill {
  const AgendaPrefill({
    this.customerId,
    this.customerName,
    this.opportunityId,
    this.title,
    this.kind,
    this.day,
  });

  final String? customerId;
  final String? customerName;
  final String? opportunityId;
  final String? title;
  final AgendaKind? kind;

  /// Dia sugerido (ex. "em 3 dias" do assistente).
  final DateTime? day;
}

final class AgendaDraft {
  const AgendaDraft({
    required this.kind,
    required this.title,
    required this.startsAt,
    required this.durationMinutes,
    this.notes,
    this.customerId,
    this.opportunityId,
    this.remindMinutes,
    this.frequency,
    this.occurrences,
  });

  final AgendaKind kind;
  final String title;
  final DateTime startsAt;
  final int durationMinutes;
  final String? notes;
  final String? customerId;
  final String? opportunityId;
  final int? remindMinutes;
  final Frequency? frequency;
  final int? occurrences;

  /// O horário vai em UTC; quem decide o dia/fuso da recorrência é o servidor.
  Map<String, dynamic> toJson({int? version}) => {
    'kind': kind.wire,
    'title': title,
    'startsAt': startsAt.toUtc().toIso8601String(),
    'durationMinutes': durationMinutes,
    'notes': ?notes,
    'customerId': ?customerId,
    'opportunityId': ?opportunityId,
    'remindMinutes': ?remindMinutes,
    if (frequency != null && version == null)
      'recurrence': {'frequency': frequency!.wire, 'occurrences': occurrences},
    'version': ?version,
  };
}

/// Posição pontual para o check-in.
typedef CheckinPosition = ({double latitude, double longitude, int? accuracy});

/// Localização indisponível (serviço desligado ou permissão negada). Mensagem para a pessoa.
final class LocationUnavailable implements Exception {
  const LocationUnavailable(this.message);

  final String message;

  @override
  String toString() => message;
}
