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

/// Portal web de cobrança, aberto pelo Android no navegador do sistema (`checkoutLink`).
/// Não é segredo. Release: obrigatoriamente HTTPS.
const String kWebPortalUrl = String.fromEnvironment(
  'TONIS_WEB_PORTAL_URL',
  defaultValue: 'http://localhost:5173',
);

/// `<portal>/cobranca`, só com esquema e host válidos (HTTPS em release). Sem token na URL.
Uri webPortalBillingUri(String value, {bool release = kReleaseMode}) {
  final uri = Uri.tryParse(value);
  if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
    throw StateError('TONIS_WEB_PORTAL_URL inválida: $value');
  }
  if (release && uri.scheme != 'https') {
    throw StateError('Build de release exige TONIS_WEB_PORTAL_URL em HTTPS.');
  }
  // Uri.replace(query: null) mantém a query original: monta do zero.
  return Uri(
    scheme: uri.scheme,
    host: uri.host,
    port: uri.hasPort ? uri.port : null,
    path: '/cobranca',
  );
}
