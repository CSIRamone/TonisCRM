import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../../core/time/business_date.dart';
import '../../auth/presentation/step_up.dart';
import '../application/commission_providers.dart';
import '../domain/commission_models.dart';

/// `/comissoes`: comissões lançadas no fechamento das vendas. Vendedor vê só as próprias;
/// gerentes e admins aprovam ou recusam (com MFA recente).
class CommissionsPage extends ConsumerWidget {
  const CommissionsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Comissões')),
      body: session == null
          ? const SignedOutView()
          : switch ((
              ref.watch(commissionsControllerProvider),
              ref.watch(commissionViewerProvider),
            )) {
              (AsyncData(value: final list), AsyncData(value: final viewer)) =>
                _CommissionsContent(entries: list, viewer: viewer),
              (AsyncError(:final error), _) || (_, AsyncError(:final error)) =>
                error is ApiProblem && error.code == 'unauthenticated'
                    ? const SignedOutView()
                    : ErrorView(
                        error: error,
                        onRetry: () {
                          ref.invalidate(commissionsControllerProvider);
                          ref.invalidate(commissionViewerProvider);
                        },
                      ),
              _ => const LoadingView(),
            },
    );
  }
}

class _CommissionsContent extends ConsumerWidget {
  const _CommissionsContent({required this.entries, required this.viewer});

  final List<CommissionEntry> entries;
  final CommissionViewer viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final filter = ref.watch(commissionFilterProvider);
    return RefreshIndicator(
      onRefresh: () => ref.refresh(commissionsControllerProvider.future),
      child: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Wrap(
            spacing: ConcreteSpacing.sm,
            runSpacing: ConcreteSpacing.sm,
            children: [
              ChoiceChip(
                label: const Text('Todas'),
                selected: filter == null,
                onSelected: (_) =>
                    ref.read(commissionFilterProvider.notifier).select(null),
              ),
              for (final s in CommissionStatus.values)
                ChoiceChip(
                  label: Text(s.filterLabel),
                  selected: filter == s,
                  onSelected: (_) =>
                      ref.read(commissionFilterProvider.notifier).select(s),
                ),
            ],
          ),
          const SizedBox(height: ConcreteSpacing.md),
          if (entries.isEmpty)
            Text(
              'Nenhuma comissão. Elas aparecem aqui quando as vendas são fechadas.',
              style: text.bodyMedium,
            ),
          for (final e in entries) ...[
            _EntryCard(entry: e, viewer: viewer),
            const SizedBox(height: ConcreteSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _EntryCard extends ConsumerWidget {
  const _EntryCard({required this.entry, required this.viewer});

  final CommissionEntry entry;
  final CommissionViewer viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final e = entry;
    final canApprove = ApprovalRules.canApprove(viewer, e);
    final canReject = ApprovalRules.canReject(viewer, e);
    return ConcreteBlock(
      marked: e.status == CommissionStatus.awaitingSecondApproval,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(viewer.nameOf(e.sellerId), style: text.titleMedium),
              ),
              _StatusLabel(status: e.status),
            ],
          ),
          Text(
            'Venda fechada em ${formatBusinessDate(e.closedAt)}',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Comissão', style: text.labelMedium),
                    MoneyText(e.commission, style: text.titleLarge),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${Bps.format(e.rateBps)} de ', style: text.bodySmall),
                  MoneyText(e.base, style: text.bodyMedium),
                ],
              ),
            ],
          ),
          Text(
            '${e.commissionBase.label} · ${e.ruleSource.label}',
            style: text.bodySmall,
          ),
          if (e.selfApproval)
            Text('Autoaprovação (registrada)', style: text.bodySmall),
          if (e.status == CommissionStatus.awaitingSecondApproval)
            Text(
              'Falta a aprovação de outro administrador.',
              style: text.bodySmall,
            ),
          if (e.rejectReason != null)
            Text('Motivo: ${e.rejectReason}', style: text.bodySmall),
          if (canApprove || canReject) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Row(
              children: [
                if (canApprove)
                  FilledButton(
                    onPressed: () => _approve(context, ref),
                    child: const Text('Aprovar'),
                  ),
                if (canApprove && canReject)
                  const SizedBox(width: ConcreteSpacing.sm),
                if (canReject)
                  OutlinedButton(
                    onPressed: () => _reject(context, ref),
                    child: const Text('Recusar'),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _approve(BuildContext context, WidgetRef ref) async {
    if (ApprovalRules.isSelf(viewer, entry)) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Aprovar a própria comissão?'),
          content: const Text(
            'Fica registrado como autoaprovação. Se a empresa tiver mais de um '
            'administrador, outro administrador ainda precisa aprovar.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Aprovar'),
            ),
          ],
        ),
      );
      if (ok != true || !context.mounted) return;
    }
    try {
      final updated = await withStepUp(
        context,
        ref,
        () => ref
            .read(commissionsControllerProvider.notifier)
            .approve(entry.commissionId),
      );
      if (context.mounted) {
        _snack(
          context,
          updated.status == CommissionStatus.awaitingSecondApproval
              ? 'Aprovada por você. Falta outro administrador.'
              : 'Comissão aprovada.',
        );
      }
    } on Object catch (e) {
      if (context.mounted) _snack(context, problemMessage(e));
    }
  }

  Future<void> _reject(BuildContext context, WidgetRef ref) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const _RejectDialog(),
    );
    if (reason == null || !context.mounted) return;
    try {
      await withStepUp(
        context,
        ref,
        () => ref
            .read(commissionsControllerProvider.notifier)
            .reject(entry.commissionId, reason),
      );
      if (context.mounted) _snack(context, 'Comissão recusada.');
    } on Object catch (e) {
      if (context.mounted) _snack(context, problemMessage(e));
    }
  }
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel({required this.status});

  final CommissionStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shape = switch (status) {
      CommissionStatus.pending => StatusShape.ring,
      CommissionStatus.awaitingSecondApproval => StatusShape.triangle,
      CommissionStatus.approved => StatusShape.dot,
      CommissionStatus.rejected => StatusShape.cross,
      CommissionStatus.canceled => StatusShape.square,
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusGlyph(shape: shape, color: theme.colorScheme.onSurface),
        const SizedBox(width: ConcreteSpacing.xs),
        Text(status.label, style: theme.textTheme.labelMedium),
      ],
    );
  }
}

class _RejectDialog extends StatefulWidget {
  const _RejectDialog();

  @override
  State<_RejectDialog> createState() => _RejectDialogState();
}

class _RejectDialogState extends State<_RejectDialog> {
  final _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Recusar comissão'),
    content: TextField(
      controller: _reason,
      maxLength: ApprovalRules.reasonMax,
      maxLines: 3,
      decoration: InputDecoration(labelText: 'Motivo', errorText: _error),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        onPressed: () {
          if (!ApprovalRules.validReason(_reason.text)) {
            setState(() => _error = 'Escreva o motivo (5 a 500 caracteres).');
            return;
          }
          Navigator.of(context).pop(_reason.text.trim());
        },
        child: const Text('Recusar'),
      ),
    ],
  );
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
