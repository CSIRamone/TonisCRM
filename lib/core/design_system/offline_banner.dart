import 'package:flutter/material.dart';

import '../theme/concrete_colors.dart';
import '../theme/concrete_spacing.dart';

/// Faixa de offline: clara, sempre no topo, anunciada por leitores de tela.
///
/// Só no app mobile (o web é online-only no MVP).
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, this.pendingChanges = 0});

  /// Alterações locais ainda não sincronizadas.
  final int pendingChanges;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final detail = switch (pendingChanges) {
      0 =>
        'Você ainda pode consultar e registrar. Sincronizamos quando a conexão voltar.',
      1 => '1 alteração será sincronizada quando a conexão voltar.',
      _ =>
        '$pendingChanges alterações serão sincronizadas quando a conexão voltar.',
    };
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        width: double.infinity,
        color: ConcreteColors.ink,
        padding: const EdgeInsets.symmetric(
          horizontal: ConcreteSpacing.md,
          vertical: ConcreteSpacing.sm,
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 12,
              height: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.fromBorderSide(
                    BorderSide(color: ConcreteColors.canary, width: 2),
                  ),
                ),
              ),
            ),
            const SizedBox(width: ConcreteSpacing.sm),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'OFFLINE  ',
                      style: text.labelMedium?.copyWith(
                        color: ConcreteColors.canary,
                      ),
                    ),
                    TextSpan(
                      text: detail,
                      style: text.bodySmall?.copyWith(
                        color: ConcreteColors.bone,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
