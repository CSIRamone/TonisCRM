// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientConfig _$ClientConfigFromJson(Map<String, dynamic> json) =>
    _ClientConfig(
      platform: json['platform'] as String,
      minSupportedVersion: json['minSupportedVersion'] as String,
      latestVersion: json['latestVersion'] as String?,
      updateRequired: json['updateRequired'] as bool,
      updateUrl: json['updateUrl'] as String?,
      billingSurface: $enumDecode(
        _$BillingSurfaceEnumMap,
        json['billingSurface'],
        unknownValue: BillingSurface.infoOnly,
      ),
      serverTime: DateTime.parse(json['serverTime'] as String),
    );

Map<String, dynamic> _$ClientConfigToJson(_ClientConfig instance) =>
    <String, dynamic>{
      'platform': instance.platform,
      'minSupportedVersion': instance.minSupportedVersion,
      'latestVersion': instance.latestVersion,
      'updateRequired': instance.updateRequired,
      'updateUrl': instance.updateUrl,
      'billingSurface': _$BillingSurfaceEnumMap[instance.billingSurface]!,
      'serverTime': instance.serverTime.toIso8601String(),
    };

const _$BillingSurfaceEnumMap = {
  BillingSurface.portal: 'portal',
  BillingSurface.checkoutLink: 'checkoutLink',
  BillingSurface.infoOnly: 'infoOnly',
};
