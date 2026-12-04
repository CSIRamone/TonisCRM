import 'package:flutter/foundation.dart';

/// URL base da API. Não é segredo: pode vir de `--dart-define`.
///
/// Dev: `http://localhost:8080` (web/iOS simulador) ou `http://10.0.2.2:8080` (emulador
/// Android). Release: obrigatoriamente HTTPS.
const String kApiBaseUrl = String.fromEnvironment(
  'TONIS_API_BASE_URL',
  defaultValue: 'http://localhost:8080',
);

/// Valida a URL base. Em release, só HTTPS (nada de tráfego em claro).
Uri parseApiBaseUrl(String value, {bool release = kReleaseMode}) {
  final uri = Uri.tryParse(value);
  if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
    throw StateError('TONIS_API_BASE_URL inválida: $value');
  }
  if (release && uri.scheme != 'https') {
    throw StateError('Build de release exige TONIS_API_BASE_URL em HTTPS.');
  }
  return uri;
}
