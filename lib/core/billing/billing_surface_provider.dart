import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../meta/application/client_config_providers.dart';
import 'billing_surface.dart';

part 'billing_surface_provider.g.dart';

/// Superfície de cobrança efetiva desta build/plataforma.
///
/// Sem `client-config` (carregando, offline ou erro) é `infoOnly`: nunca mostra preço por
/// falta de informação.
@riverpod
BillingSurface billingSurface(Ref ref) {
  final config = ref.watch(clientConfigProvider).value;
  if (config == null) return BillingSurface.infoOnly;
  return effectiveBillingSurface(
    fromServer: config.billingSurface,
    platform: defaultTargetPlatform,
    isWeb: kIsWeb,
  );
}
