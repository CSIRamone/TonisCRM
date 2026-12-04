import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'url_opener.g.dart';

/// Abre links no navegador do sistema. Substituível em testes.
abstract interface class UrlOpener {
  Future<bool> open(Uri uri);
}

class _ExternalUrlOpener implements UrlOpener {
  const _ExternalUrlOpener();

  @override
  Future<bool> open(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);
}

@Riverpod(keepAlive: true)
UrlOpener urlOpener(Ref ref) => const _ExternalUrlOpener();
