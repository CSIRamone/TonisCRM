import 'package:freezed_annotation/freezed_annotation.dart';

import '../../billing/billing_surface.dart';

part 'client_config.freezed.dart';
part 'client_config.g.dart';

/// Espelho de `ClientConfig` em `tonis-crm-api/api/openapi.yaml`.
@freezed
abstract class ClientConfig with _$ClientConfig {
  const factory ClientConfig({
    required String platform,
    required String minSupportedVersion,
    String? latestVersion,
    required bool updateRequired,
    String? updateUrl,
    @JsonKey(unknownEnumValue: BillingSurface.infoOnly)
    required BillingSurface billingSurface,
    required DateTime serverTime,
  }) = _ClientConfig;

  factory ClientConfig.fromJson(Map<String, dynamic> json) =>
      _$ClientConfigFromJson(json);
}
