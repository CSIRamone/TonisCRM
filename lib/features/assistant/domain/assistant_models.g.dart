// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssistantPolicy _$AssistantPolicyFromJson(Map<String, dynamic> json) =>
    _AssistantPolicy(
      enabled: json['enabled'] as bool,
      allowPlatform: json['allowPlatform'] as bool,
      allowByok: json['allowByok'] as bool,
      allowCopy: json['allowCopy'] as bool,
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$AssistantPolicyToJson(_AssistantPolicy instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'allowPlatform': instance.allowPlatform,
      'allowByok': instance.allowByok,
      'allowCopy': instance.allowCopy,
      'version': instance.version,
    };

_AssistantUsage _$AssistantUsageFromJson(Map<String, dynamic> json) =>
    _AssistantUsage(
      month: json['month'] as String,
      used: (json['used'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
    );

Map<String, dynamic> _$AssistantUsageToJson(_AssistantUsage instance) =>
    <String, dynamic>{
      'month': instance.month,
      'used': instance.used,
      'limit': instance.limit,
    };

_AssistantSettings _$AssistantSettingsFromJson(Map<String, dynamic> json) =>
    _AssistantSettings(
      policy: AssistantPolicy.fromJson(json['policy'] as Map<String, dynamic>),
      platformAvailable: json['platformAvailable'] as bool,
      consents: (json['consents'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      usage: AssistantUsage.fromJson(json['usage'] as Map<String, dynamic>),
      termsVersion: (json['termsVersion'] as num).toInt(),
      canEdit: json['canEdit'] as bool,
    );

Map<String, dynamic> _$AssistantSettingsToJson(_AssistantSettings instance) =>
    <String, dynamic>{
      'policy': instance.policy,
      'platformAvailable': instance.platformAvailable,
      'consents': instance.consents,
      'usage': instance.usage,
      'termsVersion': instance.termsVersion,
      'canEdit': instance.canEdit,
    };

_AssistantContext _$AssistantContextFromJson(Map<String, dynamic> json) =>
    _AssistantContext(
      system: json['system'] as String,
      prompt: json['prompt'] as String,
      schema: json['schema'] as String,
      termsVersion: (json['termsVersion'] as num).toInt(),
    );

Map<String, dynamic> _$AssistantContextToJson(_AssistantContext instance) =>
    <String, dynamic>{
      'system': instance.system,
      'prompt': instance.prompt,
      'schema': instance.schema,
      'termsVersion': instance.termsVersion,
    };
