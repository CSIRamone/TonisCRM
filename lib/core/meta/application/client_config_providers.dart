import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../network/network_providers.dart';
import '../data/client_config_repository.dart';
import '../domain/client_config.dart';
import '../domain/client_platform.dart';

part 'client_config_providers.g.dart';

@Riverpod(keepAlive: true)
ClientPlatform clientPlatform(Ref ref) => ClientPlatform.current();

/// Versão instalada no formato `x.y.z` (sem o número de build).
@Riverpod(keepAlive: true)
Future<String> installedAppVersion(Ref ref) async {
  final info = await PackageInfo.fromPlatform();
  return info.version.split('+').first;
}

@Riverpod(keepAlive: true)
ClientConfigRepository clientConfigRepository(Ref ref) =>
    ClientConfigRepository(ref.watch(apiClientProvider));

@Riverpod(keepAlive: true)
Future<ClientConfig> clientConfig(Ref ref) async {
  final version = await ref.watch(installedAppVersionProvider.future);
  return ref
      .watch(clientConfigRepositoryProvider)
      .fetch(platform: ref.watch(clientPlatformProvider), appVersion: version);
}
