import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/me.dart';
import '../../../core/billing/billing_surface.dart';
import '../../../core/billing/billing_surface_provider.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/time/business_date.dart';
import '../../auth/presentation/step_up.dart';
import '../../team/domain/team_view.dart' show MemberRole;
import '../application/subscription_providers.dart';
import '../domain/plan_change.dart';
import '../domain/subscription_view.dart';

/// Cancelar (só o titular, com MFA) e retomar (qualquer admin). Só usado dentro de
/// `if (kBillingUiCompiled)`: no iOS a tela mostra apenas o estado (Apple 2.5.19).
class CancellationSection extends ConsumerWidget {
  const CancellationSection({super.key, required this.view});

  final AdminSubscriptionView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(billingSurfaceProvider) == BillingSurface.infoOnly) {
      return const SizedBox.shrink();
    }
    final busy = ref.watch(subscriptionActionsProvider);
    final isOwner = ref.watch(meProvider).value?.role == MemberRole.owner;
    final text = Theme.of(context).textTheme;
    if (view.cancelAtPeriodEnd) {
      return Align(
        alignment: Alignment.centerLeft,
        child: FilledButton(
          onPressed: busy ? null : () => _resume(context, ref),
          child: const Text('Retomar assinatura'),
        ),
      );
    }
    if (!canCancel(view, isOwner: isOwner)) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cancelamento', style: text.titleMedium),
        const SizedBox(height: ConcreteSpacing.xs),
        Text(
          cancelIsImmediate(view)
              ? 'Com o pagamento pendente, cancelar encerra o acesso na hora.'
              : 'O acesso continua até o fim do período já pago. Sem reembolso.',
          style: text.bodySmall,
        ),
        const SizedBox(height: ConcreteSpacing.sm),
        OutlinedButton(
          onPressed: busy ? null : () => _cancel(context, ref),
          child: const Text('Cancelar assinatura'),
        ),
      ],
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final reason = await showDialog<CancelReason>(
      context: context,
      builder: (_) => _CancelDialog(view: view),
    );
    if (reason == null || !context.mounted) return;
    await _guard(context, () async {
      await withStepUp(
        context,
        ref,
        () => ref.read(subscriptionActionsProvider.notifier).cancel(reason),
      );
      return cancelIsImmediate(view)
          ? 'Assinatura cancelada.'
          : 'Cancelamento agendado.';
    });
  }

  Future<void> _resume(BuildContext context, WidgetRef ref) =>
      _guard(context, () async {
        await ref.read(subscriptionActionsProvider.notifier).resume();
        return 'Assinatura retomada. Nada muda para a equipe.';
      });

  Future<void> _guard(
    BuildContext context,
    Future<String> Function() action,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final done = await action();
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
    }
  }
}

class _CancelDialog extends StatefulWidget {
  const _CancelDialog({required this.view});

  final AdminSubscriptionView view;

  @override
  State<_CancelDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<_CancelDialog> {
  CancelReason? _reason;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final until = accessUntilIfCanceled(widget.view);
    final effect = cancelIsImmediate(widget.view)
        ? 'O acesso da equipe termina agora. Os dados ficam guardados por 60 dias; '
              'para voltar, basta pagar um plano nesse prazo.'
        : until == null
        ? 'O acesso continua até o fim do período já pago.'
        : 'O acesso continua até ${formatBusinessDate(until)}. Até lá, dá para desfazer.';
    return AlertDialog(
      title: const Text('Cancelar assinatura?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(effect, style: text.bodyMedium),
            const SizedBox(height: ConcreteSpacing.md),
            Text('Por que vocês estão saindo?', style: text.titleSmall),
            RadioGroup<CancelReason>(
              groupValue: _reason,
              onChanged: (r) => setState(() => _reason = r),
              child: Column(
                children: [
                  for (final r in CancelReason.values)
                    RadioListTile<CancelReason>(
                      value: r,
                      title: Text(r.label),
                      contentPadding: EdgeInsets.zero,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Manter assinatura'),
        ),
        FilledButton(
          onPressed: _reason == null
              ? null
              : () => Navigator.of(context).pop(_reason),
          child: const Text('Confirmar cancelamento'),
        ),
      ],
    );
  }
}
