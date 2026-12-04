import '../../network/api_client.dart';
import '../domain/client_config.dart';
import '../domain/client_platform.dart';

/// `GET /v1/meta/client-config` (público, sem token).
class ClientConfigRepository {
  const ClientConfigRepository(this._api);

  final ApiClient _api;

  Future<ClientConfig> fetch({
    required ClientPlatform platform,
    String? appVersion,
  }) async {
    final json = await _api.getJson(
      '/v1/meta/client-config',
      query: {
        'platform': platform.wire,
        if (appVersion != null) 'appVersion': appVersion,
      },
    );
    return ClientConfig.fromJson(json);
  }
}
