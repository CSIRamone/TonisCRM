import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../auth/auth_controller.dart';
import '../session/session.dart';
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
    // Lido a cada requisição: trocar de sessão não recria o cliente.
    accessToken: () => ref.read(sessionControllerProvider)?.accessToken,
    // Token vencido (10 min): renova pelo refresh e repete a chamada.
    refreshSession: () => ref.read(authControllerProvider.notifier).refresh(),
  );
}
