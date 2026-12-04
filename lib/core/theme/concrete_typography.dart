import 'package:flutter/material.dart';

/// Tipografia: IBM Plex Sans (variável) para interface e IBM Plex Mono para códigos.
///
/// A fonte é variável; o peso é aplicado por `FontVariation('wght')`, que funciona em
/// todas as plataformas, além do `fontWeight` usado como fallback.
abstract final class ConcreteTypography {
  static const sans = 'IBMPlexSans';
  static const mono = 'IBMPlexMono';

  /// Números tabulares: dígitos com a mesma largura, colunas alinhadas.
  static const tabular = [FontFeature.tabularFigures()];

  static TextStyle _style(
    double size,
    int weight,
    double height, {
    double spacing = 0,
  }) {
    return TextStyle(
      fontFamily: sans,
      fontSize: size,
      height: height,
      letterSpacing: spacing,
      fontWeight: FontWeight.values[(weight ~/ 100) - 1],
      fontVariations: [FontVariation.weight(weight.toDouble())],
    );
  }

  static TextTheme textTheme(Color color) {
    final base = TextTheme(
      displayLarge: _style(48, 700, 1.05, spacing: -1),
      displayMedium: _style(36, 700, 1.1, spacing: -0.5),
      displaySmall: _style(30, 700, 1.1),
      headlineLarge: _style(28, 700, 1.15),
      headlineMedium: _style(24, 700, 1.2),
      headlineSmall: _style(20, 700, 1.25),
      titleLarge: _style(18, 600, 1.3),
      titleMedium: _style(16, 600, 1.35),
      titleSmall: _style(14, 600, 1.35),
      bodyLarge: _style(16, 400, 1.5),
      bodyMedium: _style(14, 400, 1.45),
      bodySmall: _style(12, 400, 1.4),
      labelLarge: _style(14, 600, 1.2, spacing: 0.4),
      labelMedium: _style(12, 600, 1.2, spacing: 0.6),
      labelSmall: _style(11, 600, 1.2, spacing: 0.8),
    );
    return base.apply(bodyColor: color, displayColor: color);
  }

  /// Estilo para valores numéricos (dinheiro, quantidades): tabular e mais pesado.
  static TextStyle numeric(TextStyle base) =>
      base.copyWith(fontFeatures: tabular);

  /// Estilo para códigos (Pix copia e cola, IDs).
  static TextStyle code(TextStyle base) => base.copyWith(
    fontFamily: mono,
    fontVariations: const [],
    fontFeatures: tabular,
  );
}
