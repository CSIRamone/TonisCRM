import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'api_client.dart';
import 'api_config.dart';

part 'network_providers.g.dart';

@Riverpod(keepAlive: true)
http.Client httpClient(Ref ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) {
  return ApiClient(
    baseUrl: parseApiBaseUrl(kApiBaseUrl),
    httpClient: ref.watch(httpClientProvider),
  );
}
