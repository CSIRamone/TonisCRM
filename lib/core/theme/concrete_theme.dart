import 'package:flutter/material.dart';

import 'concrete_colors.dart';
import 'concrete_spacing.dart';
import 'concrete_typography.dart';

/// Tema "Concreto": blocos com contorno de 2 dp, cantos retos, sem sombras.
abstract final class ConcreteTheme {
  static ThemeData light() => _build(
    brightness: Brightness.light,
    background: ConcreteColors.bone,
    surface: ConcreteColors.bone,
    surfaceAlt: ConcreteColors.boneDim,
    foreground: ConcreteColors.ink,
    muted: ConcreteColors.graphite,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    background: ConcreteColors.ink,
    surface: ConcreteColors.ink,
    surfaceAlt: ConcreteColors.inkRaised,
    foreground: ConcreteColors.bone,
    muted: const Color(0xFFBDB7AB),
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color surfaceAlt,
    required Color foreground,
    required Color muted,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: foreground,
      onPrimary: background,
      secondary: ConcreteColors.canary,
      onSecondary: ConcreteColors.ink,
      tertiary: muted,
      onTertiary: background,
      error: ConcreteColors.danger,
      onError: Colors.white,
      surface: surface,
      onSurface: foreground,
      onSurfaceVariant: muted,
      surfaceContainerHighest: surfaceAlt,
      outline: foreground,
      outlineVariant: muted,
    );
    final text = ConcreteTypography.textTheme(foreground);
    const square = RoundedRectangleBorder();
    final outline = BorderSide(
      color: foreground,
      width: ConcreteSpacing.outline,
    );
    const minSize = Size(
      ConcreteSpacing.minTouchTarget,
      ConcreteSpacing.minTouchTarget,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: ConcreteTypography.sans,
      textTheme: text,
      splashFactory: NoSplash.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        shape: Border(bottom: outline),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(side: outline),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: foreground,
          foregroundColor: background,
          minimumSize: minSize,
          shape: square,
          textStyle: text.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: ConcreteSpacing.lg),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: foreground,
          minimumSize: minSize,
          shape: square,
          side: outline,
          textStyle: text.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: ConcreteSpacing.lg),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: foreground,
          minimumSize: minSize,
          shape: square,
          textStyle: text.labelLarge?.copyWith(
            decoration: TextDecoration.underline,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: outline,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: outline,
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: ConcreteColors.canary, width: 3),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: ConcreteColors.danger,
            width: ConcreteSpacing.outline,
          ),
        ),
        labelStyle: text.bodyMedium?.copyWith(color: muted),
      ),
      dividerTheme: DividerThemeData(
        color: foreground,
        thickness: ConcreteSpacing.outline,
        space: 0,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(side: outline),
        backgroundColor: surface,
        labelStyle: text.labelMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: foreground,
        contentTextStyle: text.bodyMedium?.copyWith(color: background),
        shape: square,
        behavior: SnackBarBehavior.floating,
      ),
      focusColor: ConcreteColors.canary,
    );
  }
}
