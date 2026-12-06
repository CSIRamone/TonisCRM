import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../application/subscription_providers.dart';
import '../domain/subscription_alert.dart';

/// Aviso de assinatura no início: prazos (admin) ou "avise o admin" (demais). Some sem aviso,
/// enquanto carrega ou se a consulta falhar (a tela de Assinatura mostra o detalhe).
class SubscriptionAlertBanner extends ConsumerWidget {
  const SubscriptionAlertBanner({super.key, this.now});

  final DateTime Function()? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(subscriptionViewProvider).value;
    if (view == null) return const SizedBox.shrink();
    final alert = SubscriptionAlert.of(view, (now ?? DateTime.now)());
    if (alert == null) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: ConcreteSpacing.md),
      child: Semantics(
        container: true,
        liveRegion: true,
        child: InkWell(
          onTap: () => context.push('/cobranca'),
          child: ConcreteBlock(
            marked: alert.urgent,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ASSINATURA', style: text.labelSmall),
                      Text(alert.message),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
