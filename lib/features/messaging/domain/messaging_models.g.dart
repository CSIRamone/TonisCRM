// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messaging_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageTemplate _$MessageTemplateFromJson(Map<String, dynamic> json) =>
    _MessageTemplate(
      templateId: json['templateId'] as String,
      name: json['name'] as String,
      body: json['body'] as String,
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$MessageTemplateToJson(_MessageTemplate instance) =>
    <String, dynamic>{
      'templateId': instance.templateId,
      'name': instance.name,
      'body': instance.body,
      'version': instance.version,
    };

_ContactLogEntry _$ContactLogEntryFromJson(Map<String, dynamic> json) =>
    _ContactLogEntry(
      logId: json['logId'] as String,
      customerId: json['customerId'] as String,
      opportunityId: json['opportunityId'] as String?,
      channel: json['channel'] as String,
      templateId: json['templateId'] as String?,
      templateName: json['templateName'] as String?,
      actorId: json['actorId'] as String,
      actorName: json['actorName'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ContactLogEntryToJson(_ContactLogEntry instance) =>
    <String, dynamic>{
      'logId': instance.logId,
      'customerId': instance.customerId,
      'opportunityId': instance.opportunityId,
      'channel': instance.channel,
      'templateId': instance.templateId,
      'templateName': instance.templateName,
      'actorId': instance.actorId,
      'actorName': instance.actorName,
      'createdAt': instance.createdAt.toIso8601String(),
    };
