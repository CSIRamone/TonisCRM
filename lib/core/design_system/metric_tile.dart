import 'package:flutter/material.dart';

import '../theme/concrete_spacing.dart';
import '../theme/concrete_typography.dart';
import 'concrete_block.dart';

/// Número-chave do painel: rótulo em caixa alta, valor grande e tabular, nota opcional.
class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.label,
    required this.value,
    this.note,
    this.marked = false,
  });

  final String label;
  final String value;
  final String? note;
  final bool marked;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Semantics(
      container: true,
      label: note == null ? '$label: $value' : '$label: $value. $note',
      excludeSemantics: true,
      child: ConcreteBlock(
        marked: marked,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label.toUpperCase(),
              style: text.labelSmall?.copyWith(color: muted),
            ),
            const SizedBox(height: ConcreteSpacing.sm),
            Text(
              value,
              style: ConcreteTypography.numeric(
                text.headlineMedium ?? const TextStyle(),
              ),
            ),
            if (note != null) ...[
              const SizedBox(height: ConcreteSpacing.xs),
              Text(note!, style: text.bodySmall?.copyWith(color: muted)),
            ],
          ],
        ),
      ),
    );
  }
}
