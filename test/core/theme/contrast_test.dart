import 'dart:math' as math;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/theme/concrete_colors.dart';

double _channel(double c) =>
    c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

double _luminance(Color c) =>
    0.2126 * _channel(c.r) + 0.7152 * _channel(c.g) + 0.0722 * _channel(c.b);

double contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  // WCAG 2.1 AA: texto normal >= 4.5; contornos e componentes >= 3.
  const text = <String, (Color, Color)>{
    'tinta sobre osso': (ConcreteColors.ink, ConcreteColors.bone),
    'tinta sobre osso escuro': (ConcreteColors.ink, ConcreteColors.boneDim),
    'grafite sobre osso': (ConcreteColors.graphite, ConcreteColors.bone),
    'grafite sobre osso escuro': (
      ConcreteColors.graphite,
      ConcreteColors.boneDim,
    ),
    'osso sobre tinta': (ConcreteColors.bone, ConcreteColors.ink),
    'tinta sobre canário': (ConcreteColors.ink, ConcreteColors.canary),
    'canário sobre tinta (faixa offline)': (
      ConcreteColors.canary,
      ConcreteColors.ink,
    ),
    'erro sobre osso': (ConcreteColors.danger, ConcreteColors.bone),
    'sucesso sobre osso': (ConcreteColors.success, ConcreteColors.bone),
    'texto secundário escuro': (Color(0xFFBDB7AB), ConcreteColors.ink),
  };

  for (final MapEntry(key: name, value: (fg, bg)) in text.entries) {
    test('contraste AA: $name', () {
      expect(contrast(fg, bg), greaterThanOrEqualTo(4.5));
    });
  }

  test('canário nunca serve de texto sobre osso', () {
    expect(
      contrast(ConcreteColors.canary, ConcreteColors.bone),
      lessThan(3),
      reason: 'se um dia passar a ter contraste, rever a regra "só marcador"',
    );
  });
}
