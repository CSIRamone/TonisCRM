import 'package:flutter/material.dart';

import '../theme/concrete_colors.dart';
import '../theme/concrete_spacing.dart';

/// Estados da assinatura como o usuário os vê. "A vencer" é derivado (D-7), não persistido.
enum SubscriptionStatus {
  trial(StatusShape.ring, 'TRIAL', 'Período de teste'),
  active(StatusShape.dot, 'ATIVA', 'Assinatura ativa'),
  expiring(StatusShape.triangle, 'A VENCER', 'Assinatura a vencer'),
  grace(StatusShape.diamond, 'CARÊNCIA', 'Assinatura em carência'),
  suspended(
    StatusShape.square,
    'SUSPENSA',
    'Assinatura suspensa, somente leitura',
  ),
  canceled(StatusShape.cross, 'CANCELADA', 'Assinatura cancelada');

  const SubscriptionStatus(this.shape, this.label, this.semanticLabel);

  /// Forma que distingue o estado sem depender de cor (○ ● ▲ ◆ ■ ✕).
  final StatusShape shape;
  final String label;
  final String semanticLabel;
}

/// Selo de estado: forma + texto, com cor só como reforço.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final SubscriptionStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fg = theme.colorScheme.onSurface;
    final (Color background, Color foreground) = switch (status) {
      SubscriptionStatus.expiring ||
      SubscriptionStatus.grace => (ConcreteColors.canary, ConcreteColors.ink),
      SubscriptionStatus.suspended => (fg, theme.colorScheme.surface),
      _ => (theme.colorScheme.surface, fg),
    };
    return Semantics(
      label: status.semanticLabel,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          border: Border.all(color: fg, width: ConcreteSpacing.outline),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: ConcreteSpacing.sm,
            vertical: ConcreteSpacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              StatusGlyph(shape: status.shape, color: foreground),
              const SizedBox(width: ConcreteSpacing.xs),
              Text(
                status.label,
                style: theme.textTheme.labelMedium?.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Formas dos estados. Desenhadas em vetor: as fontes do app não têm esses glifos, e o
/// fallback de fonte buscaria arquivos na CDN no web e variaria entre sistemas no mobile.
enum StatusShape { ring, dot, triangle, diamond, square, cross }

class StatusGlyph extends StatelessWidget {
  const StatusGlyph({
    super.key,
    required this.shape,
    required this.color,
    this.size = 10,
  });

  final StatusShape shape;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GlyphPainter(shape, color),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  _GlyphPainter(this.shape, this.color);

  final StatusShape shape;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = color;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final r = Offset.zero & size;
    final c = r.center;
    switch (shape) {
      case StatusShape.ring:
        canvas.drawCircle(c, size.width / 2 - 1, stroke);
      case StatusShape.dot:
        canvas.drawCircle(c, size.width / 2, fill);
      case StatusShape.triangle:
        canvas.drawPath(
          Path()
            ..moveTo(c.dx, r.top)
            ..lineTo(r.right, r.bottom)
            ..lineTo(r.left, r.bottom)
            ..close(),
          fill,
        );
      case StatusShape.diamond:
        canvas.drawPath(
          Path()
            ..moveTo(c.dx, r.top)
            ..lineTo(r.right, c.dy)
            ..lineTo(c.dx, r.bottom)
            ..lineTo(r.left, c.dy)
            ..close(),
          fill,
        );
      case StatusShape.square:
        canvas.drawRect(r, fill);
      case StatusShape.cross:
        canvas
          ..drawLine(r.topLeft, r.bottomRight, stroke)
          ..drawLine(r.topRight, r.bottomLeft, stroke);
    }
  }

  @override
  bool shouldRepaint(_GlyphPainter old) =>
      old.shape != shape || old.color != color;
}
