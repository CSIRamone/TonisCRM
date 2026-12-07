import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../application/onboarding_providers.dart';

/// Primeiros passos no início. Some quando tudo está feito, ao ocultar ou se falhar
/// (sem rede, por exemplo): não atrapalha o uso.
class OnboardingChecklist extends ConsumerWidget {
  const OnboardingChecklist({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(onboardingDismissedProvider)) return const SizedBox.shrink();
    final onboarding = ref.watch(onboardingProvider).value;
    if (onboarding == null || onboarding.complete || onboarding.steps.isEmpty) {
      return const SizedBox.shrink();
    }
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: ConcreteSpacing.md),
      child: ConcreteBlock(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Primeiros passos', style: text.titleMedium),
                ),
                Text(
                  '${onboarding.done}/${onboarding.steps.length}',
                  style: text.labelLarge?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            for (final s in onboarding.steps)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                // Estado por forma e texto, não só por cor.
                leading: Icon(
                  s.done ? Icons.check_box : Icons.check_box_outline_blank,
                  semanticLabel: s.done ? 'Feito' : 'A fazer',
                ),
                title: Text(
                  s.kind.label,
                  style: s.done
                      ? text.bodyMedium?.copyWith(
                          decoration: TextDecoration.lineThrough,
                        )
                      : text.bodyMedium,
                ),
                trailing: s.done ? null : const Icon(Icons.chevron_right),
                onTap: s.done
                    ? null
                    : () async {
                        await context.push(s.kind.path);
                        ref.invalidate(onboardingProvider);
                      },
              ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () =>
                    ref.read(onboardingDismissedProvider.notifier).dismiss(),
                child: const Text('Ocultar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
