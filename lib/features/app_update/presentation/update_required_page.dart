import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/meta/domain/client_platform.dart';
import '../application/update_gate.dart';
import '../application/url_opener.dart';

/// Tela de bloqueio quando a versão instalada não é mais suportada.
class UpdateRequiredPage extends ConsumerWidget {
  const UpdateRequiredPage({super.key, required this.gate});

  final UpdateRequired gate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final url = gate.downloadUrl;
    final instructions = switch (gate.platform) {
      ClientPlatform.android when url != null =>
        'Baixe a nova versão e abra o arquivo para instalar. O Android confirma '
            'que é o mesmo app e mantém seus dados.',
      ClientPlatform.android =>
        'Peça o link da nova versão ao administrador da sua empresa.',
      ClientPlatform.ios => 'Atualize o app pela App Store.',
      ClientPlatform.web => 'Recarregue a página para carregar a nova versão.',
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(ConcreteSpacing.lg),
              child: ConcreteBlock(
                marked: true,
                padding: const EdgeInsets.all(ConcreteSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ATUALIZAÇÃO OBRIGATÓRIA', style: text.labelMedium),
                    const SizedBox(height: ConcreteSpacing.sm),
                    Text(
                      'Esta versão não é mais suportada',
                      style: text.headlineMedium,
                    ),
                    const SizedBox(height: ConcreteSpacing.md),
                    Text(
                      'Versão mínima: ${gate.minSupportedVersion}',
                      style: ConcreteTypography.numeric(
                        text.bodyLarge ?? const TextStyle(),
                      ),
                    ),
                    const SizedBox(height: ConcreteSpacing.sm),
                    Text(instructions, style: text.bodyMedium),
                    if (url != null) ...[
                      const SizedBox(height: ConcreteSpacing.lg),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () =>
                              ref.read(urlOpenerProvider).open(url),
                          child: const Text('Baixar atualização'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Envolve o app: mostra a tela de bloqueio quando a atualização é obrigatória.
class UpdateGateScope extends ConsumerWidget {
  const UpdateGateScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(updateGateProvider)) {
      final UpdateRequired gate => UpdateRequiredPage(gate: gate),
      UpdateAllowed() => child,
    };
  }
}
