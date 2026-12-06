// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agenda_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgendaCheckin _$AgendaCheckinFromJson(Map<String, dynamic> json) =>
    _AgendaCheckin(
      at: DateTime.parse(json['at'] as String),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      accuracyMeters: (json['accuracyMeters'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AgendaCheckinToJson(_AgendaCheckin instance) =>
    <String, dynamic>{
      'at': instance.at.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'accuracyMeters': instance.accuracyMeters,
    };

_AgendaItem _$AgendaItemFromJson(Map<String, dynamic> json) => _AgendaItem(
  itemId: json['itemId'] as String,
  kind: $enumDecode(
    _$AgendaKindEnumMap,
    json['kind'],
    unknownValue: AgendaKind.task,
  ),
  title: json['title'] as String,
  notes: json['notes'] as String?,
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  opportunityId: json['opportunityId'] as String?,
  ownerId: json['ownerId'] as String,
  ownerName: json['ownerName'] as String?,
  startsAt: DateTime.parse(json['startsAt'] as String),
  durationMinutes: (json['durationMinutes'] as num).toInt(),
  remindMinutes: (json['remindMinutes'] as num?)?.toInt(),
  status: $enumDecode(
    _$AgendaStatusEnumMap,
    json['status'],
    unknownValue: AgendaStatus.open,
  ),
  outcome: json['outcome'] as String?,
  doneAt: json['doneAt'] == null
      ? null
      : DateTime.parse(json['doneAt'] as String),
  seriesId: json['seriesId'] as String?,
  checkin: json['checkin'] == null
      ? null
      : AgendaCheckin.fromJson(json['checkin'] as Map<String, dynamic>),
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$AgendaItemToJson(_AgendaItem instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'kind': _$AgendaKindEnumMap[instance.kind]!,
      'title': instance.title,
      'notes': instance.notes,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'opportunityId': instance.opportunityId,
      'ownerId': instance.ownerId,
      'ownerName': instance.ownerName,
      'startsAt': instance.startsAt.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'remindMinutes': instance.remindMinutes,
      'status': _$AgendaStatusEnumMap[instance.status]!,
      'outcome': instance.outcome,
      'doneAt': instance.doneAt?.toIso8601String(),
      'seriesId': instance.seriesId,
      'checkin': instance.checkin,
      'version': instance.version,
    };

const _$AgendaKindEnumMap = {
  AgendaKind.visit: 'VISIT',
  AgendaKind.call: 'CALL',
  AgendaKind.meeting: 'MEETING',
  AgendaKind.task: 'TASK',
};

const _$AgendaStatusEnumMap = {
  AgendaStatus.open: 'OPEN',
  AgendaStatus.done: 'DONE',
  AgendaStatus.canceled: 'CANCELED',
};
