import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../application/agenda_providers.dart';
import '../domain/agenda_models.dart';

/// `/pauta/:id`: concluir, desfazer, cancelar (este ou a série), check-in e editar.
class AgendaDetailPage extends ConsumerWidget {
  const AgendaDetailPage({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(agendaItemProvider(itemId))) {
        AsyncData(value: final item) => _Detail(item: item),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Compromisso')),
          body: ErrorView(
            error: error,
            onRetry: () => ref.invalidate(agendaItemProvider(itemId)),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

class _Detail extends ConsumerStatefulWidget {
  const _Detail({required this.item});

  final AgendaItem item;

  @override
  ConsumerState<_Detail> createState() => _DetailState();
}

class _DetailState extends ConsumerState<_Detail> {
  static final _when = DateFormat("EEEE, dd/MM/yyyy 'às' HH:mm", 'pt_BR');
  static final _short = DateFormat("dd/MM 'às' HH:mm", 'pt_BR');

  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final i = widget.item;
    final text = Theme.of(context).textTheme;
    final open = i.status == AgendaStatus.open;
    final viewer = ref.watch(agendaViewerIdProvider).value;
    final canCheckin =
        open &&
        i.kind == AgendaKind.visit &&
        i.checkin == null &&
        viewer != null &&
        viewer == i.ownerId;
    return Scaffold(
      appBar: AppBar(
        title: Text(i.kind.label),
        actions: [
          if (open)
            TextButton(
              onPressed: _busy
                  ? null
                  : () => context.push('/pauta/${i.itemId}/editar'),
              child: const Text('Editar'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text(i.title, style: text.titleLarge),
          Text(_when.format(i.startsAt.toLocal())),
          Text(
            [
              i.status.label,
              if (i.durationMinutes > 0) '${i.durationMinutes} min',
              if (i.remindMinutes != null) 'com lembrete por e-mail',
              if (i.seriesId != null) 'repete',
              if (i.ownerName != null) 'de ${i.ownerName}',
            ].join(' · '),
            style: text.bodySmall,
          ),
          if (i.customerName != null) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Text('Cliente: ${i.customerName}'),
          ],
          if (i.opportunityId != null)
            TextButton.icon(
              onPressed: () => context.push('/funil/${i.opportunityId}'),
              icon: const Icon(Icons.trending_up),
              label: const Text('Ver oportunidade'),
            ),
          if (i.notes != null) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Text(i.notes!),
          ],
          if (i.outcome != null) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Text('Resultado: ${i.outcome}'),
          ],
          if (i.checkin != null) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Text(
              'Check-in em ${_short.format(i.checkin!.at.toLocal())}'
              '${i.checkin!.accuracyMeters == null ? '' : ' (precisão ~${i.checkin!.accuracyMeters} m)'}',
              style: text.bodySmall,
            ),
          ],
          const SizedBox(height: ConcreteSpacing.lg),
          if (canCheckin) ...[
            OutlinedButton.icon(
              onPressed: _busy ? null : _checkin,
              icon: const Icon(Icons.place),
              label: const Text('Fazer check-in'),
            ),
            Text(
              'Registra onde você está agora, uma vez só. Opcional.',
              style: text.bodySmall,
            ),
            const SizedBox(height: ConcreteSpacing.md),
          ],
          if (open) ...[
            FilledButton(
              onPressed: _busy ? null : _done,
              child: const Text('Concluir'),
            ),
            const SizedBox(height: ConcreteSpacing.sm),
            OutlinedButton(
              onPressed: _busy ? null : _cancel,
              child: const Text('Cancelar compromisso'),
            ),
          ] else if (i.status == AgendaStatus.done)
            OutlinedButton(
              onPressed: _busy
                  ? null
                  : () => _run(
                      () => ref.read(agendaRepositoryProvider).reopen(i.itemId),
                      'Compromisso reaberto.',
                    ),
              child: const Text('Desfazer conclusão'),
            ),
        ],
      ),
    );
  }

  Future<void> _done() async {
    final outcome = await showDialog<String>(
      context: context,
      builder: (_) => const _OutcomeDialog(),
    );
    if (outcome == null || !mounted) return;
    await _run(
      () => ref
          .read(agendaRepositoryProvider)
          .done(widget.item.itemId, outcome.isEmpty ? null : outcome),
      'Compromisso concluído.',
    );
  }

  Future<void> _cancel() async {
    final inSeries = widget.item.seriesId != null;
    final following = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancelar compromisso?'),
        content: Text(
          inSeries
              ? 'Este compromisso se repete.'
              : 'Ele fica na pauta como cancelado.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Voltar'),
          ),
          if (inSeries)
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Este e os próximos'),
            ),
          FilledButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(inSeries ? 'Só este' : 'Cancelar'),
          ),
        ],
      ),
    );
    if (following == null || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final n = await ref
          .read(agendaRepositoryProvider)
          .cancel(widget.item.itemId, following: following);
      if (!mounted) return;
      refreshAgenda(ref, itemId: widget.item.itemId);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            n > 1 ? '$n compromissos cancelados.' : 'Compromisso cancelado.',
          ),
        ),
      );
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _checkin() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    final CheckinPosition position;
    try {
      position = await ref.read(locationReaderProvider)();
    } on LocationUnavailable catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
      if (mounted) setState(() => _busy = false);
      return;
    } on Object {
      messenger.showSnackBar(
        const SnackBar(content: Text('Não deu para obter a localização.')),
      );
      if (mounted) setState(() => _busy = false);
      return;
    }
    if (!mounted) return;
    await _run(
      () => ref
          .read(agendaRepositoryProvider)
          .checkin(widget.item.itemId, position),
      'Check-in feito.',
    );
  }

  Future<void> _run(Future<AgendaItem> Function() action, String done) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return;
      refreshAgenda(ref, itemId: widget.item.itemId);
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

class _OutcomeDialog extends StatefulWidget {
  const _OutcomeDialog();

  @override
  State<_OutcomeDialog> createState() => _OutcomeDialogState();
}

class _OutcomeDialogState extends State<_OutcomeDialog> {
  final _outcome = TextEditingController();

  @override
  void dispose() {
    _outcome.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Concluir compromisso'),
    content: TextField(
      controller: _outcome,
      maxLines: 3,
      maxLength: 2000,
      decoration: const InputDecoration(labelText: 'Como foi? (opcional)'),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Voltar'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _outcome.text.trim()),
        child: const Text('Concluir'),
      ),
    ],
  );
}
