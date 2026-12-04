import 'package:flutter/material.dart';

import '../theme/concrete_colors.dart';
import '../theme/concrete_spacing.dart';

/// Bloco básico do Concreto: contorno de 2 dp, cantos retos, sem sombra.
///
/// [marked] adiciona a faixa amarelo-canário à esquerda (item atual ou destaque).
class ConcreteBlock extends StatelessWidget {
  const ConcreteBlock({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(ConcreteSpacing.md),
    this.marked = false,
    this.filled = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool marked;

  /// Fundo na cor de primeiro plano (bloco invertido).
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final content = Padding(padding: padding, child: child);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: filled ? scheme.onSurface : scheme.surface,
        border: Border.all(
          color: scheme.outline,
          width: ConcreteSpacing.outline,
        ),
      ),
      child: marked
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(
                    width: 8,
                    child: ColoredBox(color: ConcreteColors.canary),
                  ),
                  Expanded(child: content),
                ],
              ),
            )
          : content,
    );
  }
}
