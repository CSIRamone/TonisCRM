import 'package:flutter/foundation.dart';

/// Plataforma informada ao servidor (`ClientPlatform` no contrato).
enum ClientPlatform {
  android,
  ios,
  web;

  String get wire => name;

  static ClientPlatform current({
    bool isWeb = kIsWeb,
    TargetPlatform? platform,
  }) {
    if (isWeb) return ClientPlatform.web;
    return switch (platform ?? defaultTargetPlatform) {
      TargetPlatform.android => ClientPlatform.android,
      TargetPlatform.iOS => ClientPlatform.ios,
      // Desktop não é alvo do produto; trata como web (sem cobrança por link).
      _ => ClientPlatform.web,
    };
  }
}
