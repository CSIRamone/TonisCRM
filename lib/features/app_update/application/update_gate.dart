import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/meta/application/client_config_providers.dart';
import '../../../core/meta/domain/client_platform.dart';

part 'update_gate.g.dart';

/// Se o app pode seguir ou se precisa ser atualizado antes.
sealed class UpdateGate {
  const UpdateGate();
}

final class UpdateAllowed extends UpdateGate {
  const UpdateAllowed();
}

final class UpdateRequired extends UpdateGate {
  const UpdateRequired({
    required this.platform,
    required this.minSupportedVersion,
    this.downloadUrl,
  });

  final ClientPlatform platform;
  final String minSupportedVersion;

  /// Só Android (APK direto) e só HTTPS. Nulo nas demais plataformas.
  final Uri? downloadUrl;
}

/// Bloqueia só quando o servidor confirma que a versão é antiga.
///
/// Carregando, sem conexão ou com erro, o app segue: o uso offline é suportado e o
/// servidor recusa clientes antigos nos endpoints autenticados.
@riverpod
UpdateGate updateGate(Ref ref) {
  final config = ref.watch(clientConfigProvider).value;
  if (config == null || !config.updateRequired) return const UpdateAllowed();
  final platform = ref.watch(clientPlatformProvider);
  return UpdateRequired(
    platform: platform,
    minSupportedVersion: config.minSupportedVersion,
    downloadUrl: platform == ClientPlatform.android
        ? safeDownloadUrl(config.updateUrl)
        : null,
  );
}

/// Só aceita URL HTTPS absoluta, sem credenciais embutidas.
Uri? safeDownloadUrl(String? value) {
  if (value == null) return null;
  final uri = Uri.tryParse(value);
  if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) return null;
  if (uri.userInfo.isNotEmpty) return null;
  return uri;
}
