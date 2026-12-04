import 'package:flutter/painting.dart';

/// Tokens de cor da direção "Concreto": preto e osso, com amarelo-canário só como marcador.
///
/// Status nunca depende só de cor: sempre há forma e texto (ver `StatusBadge`).
abstract final class ConcreteColors {
  /// Preto de tinta: texto principal, contornos e superfícies escuras.
  static const ink = Color(0xFF111111);

  /// Osso: fundo principal do tema claro.
  static const bone = Color(0xFFEFEBE3);

  /// Osso mais escuro: superfícies secundárias e linhas de tabela alternadas.
  static const boneDim = Color(0xFFE2DCD0);

  /// Grafite: texto secundário (contraste AA sobre osso).
  static const graphite = Color(0xFF4A4A47);

  /// Amarelo-canário: só marcador (destaque, foco, item atual). Nunca texto sobre osso.
  static const canary = Color(0xFFFFD60A);

  /// Erro e atenção forte. Sempre acompanhado de forma e texto.
  static const danger = Color(0xFFB3261E);

  /// Confirmação. Sempre acompanhado de forma e texto.
  static const success = Color(0xFF1E6B3A);

  /// Superfície elevada no tema escuro.
  static const inkRaised = Color(0xFF1E1E1C);
}
