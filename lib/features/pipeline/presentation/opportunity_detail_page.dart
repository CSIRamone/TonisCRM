import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../agenda/domain/agenda_models.dart';
import '../../customer/application/customer_providers.dart';
import '../../messaging/presentation/whatsapp_flow.dart';
import '../application/pipeline_providers.dart';
import '../domain/pipeline_models.dart';

/// `/funil/:id`: dados, mudar de etapa, ganhar, perder, reabrir, atividades e histórico.
class OpportunityDetailPage extends ConsumerWidget {
  const OpportunityDetailPage({super.key, required this.opportunityId});

  final String opportunityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(opportunityDetailProvider(opportunityId))) {
        AsyncData(value: final o) => _Detail(opportunity: o),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Oportunidade')),
          body: ErrorView(
            error: error,
            onRetry: () =>
                ref.invalidate(opportunityDetailProvider(opportunityId)),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

class _Detail extends ConsumerStatefulWidget {
  const _Detail({required this.opportunity});

  final Opportunity opportunity;

  @override
  ConsumerState<_Detail> createState() => _DetailState();
}

class _DetailState extends ConsumerState<_Detail> {
  static final _day = DateFormat('dd/MM/yyyy', 'pt_BR');
  static final _when = DateFormat("dd/MM/yyyy 'às' HH:mm", 'pt_BR');

  final _note = TextEditingController();
  ActivityKind _kind = ActivityKind.call;
  bool _busy = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.opportunity;
    final text = Theme.of(context).textTheme;
    final open = o.status == OpportunityStatus.open;
    final stages = open
        ? ref.watch(pipelineStagesProvider).value ?? const <PipelineStage>[]
        : const <PipelineStage>[];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Oportunidade'),
        actions: [
          if (open)
            TextButton(
              onPressed: _busy
                  ? null
                  : () => context.push('/funil/${o.opportunityId}/editar'),
              child: const Text('Editar'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text(o.title, style: text.titleLarge),
          if (o.customerName != null) Text(o.customerName!),
          Text(
            [
              switch (o.status) {
                OpportunityStatus.open => o.stageName ?? 'Em aberto',
                _ => o.status.label,
              },
              o.estimated.format(),
              if (o.expectedCloseDate != null)
                'previsão ${_day.format(o.expectedCloseDate!)}',
              if (o.ownerName != null) 'responsável: ${o.ownerName}',
            ].join(' · '),
            style: text.bodySmall,
          ),
          if (o.lostReason != null)
            Text(
              'Motivo da perda: ${o.lostReason!.label}'
              '${o.lostNote == null ? '' : ' — ${o.lostNote}'}',
              style: text.bodySmall,
            ),
          const SizedBox(height: ConcreteSpacing.md),
          if (open) ...[
            if (stages.length > 1)
              DropdownButtonFormField<String>(
                key: ValueKey('stage-${o.stageId}'),
                initialValue: stages.any((s) => s.stageId == o.stageId)
                    ? o.stageId
                    : null,
                decoration: const InputDecoration(labelText: 'Etapa'),
                items: [
                  for (final s in stages)
                    DropdownMenuItem(value: s.stageId, child: Text(s.name)),
                ],
                onChanged: _busy
                    ? null
                    : (v) {
                        if (v != null && v != o.stageId) {
                          final stage = stages.firstWhere(
                            (s) => s.stageId == v,
                          );
                          _run(
                            () => ref
                                .read(pipelineRepositoryProvider)
                                .move(o.opportunityId, v),
                            'Movida para ${stage.name}.',
                          );
                        }
                      },
              ),
            const SizedBox(height: ConcreteSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: _busy
                        ? null
                        : () => _run(
                            () => ref
                                .read(pipelineRepositoryProvider)
                                .win(o.opportunityId),
                            'Oportunidade ganha.',
                          ),
                    child: const Text('Ganhou'),
                  ),
                ),
                const SizedBox(width: ConcreteSpacing.sm),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _busy ? null : _lose,
                    child: const Text('Perdeu'),
                  ),
                ),
              ],
            ),
          ] else
            OutlinedButton(
              onPressed: _busy
                  ? null
                  : () => _run(
                      () => ref
                          .read(pipelineRepositoryProvider)
                          .reopen(o.opportunityId),
                      'Oportunidade reaberta.',
                    ),
              child: const Text('Reabrir'),
            ),
          if (open)
            TextButton.icon(
              onPressed: _busy
                  ? null
                  : () => context.push(
                      '/pauta/nova',
                      extra: AgendaPrefill(
                        customerId: o.customerId,
                        customerName: o.customerName,
                        opportunityId: o.opportunityId,
                        title: o.title,
                      ),
                    ),
              icon: const Icon(Icons.event),
              label: const Text('Agendar compromisso'),
            ),
          if (open)
            TextButton.icon(
              onPressed: _busy ? null : _whatsApp,
              icon: const Icon(Icons.chat_outlined),
              label: const Text('WhatsApp'),
            ),
          const SizedBox(height: ConcreteSpacing.lg),
          Text('Registrar atividade', style: text.titleMedium),
          Wrap(
            spacing: ConcreteSpacing.sm,
            children: [
              for (final k in ActivityKind.values.where((k) => k.manual))
                ChoiceChip(
                  label: Text(k.label),
                  selected: _kind == k,
                  onSelected: (_) => setState(() => _kind = k),
                ),
            ],
          ),
          TextField(
            controller: _note,
            maxLines: 3,
            maxLength: 2000,
            decoration: const InputDecoration(labelText: 'O que aconteceu'),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: _busy ? null : _addActivity,
              child: const Text('Registrar'),
            ),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Text('Histórico', style: text.titleMedium),
          for (final a in o.activities)
            Padding(
              padding: const EdgeInsets.only(top: ConcreteSpacing.sm),
              child: ConcreteBlock(
                padding: const EdgeInsets.all(ConcreteSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_activityTitle(a), style: text.titleSmall),
                    if (a.body != null) Text(a.body!),
                    if (a.redacted)
                      Text(
                        'Texto apagado (cliente anonimizado).',
                        style: text.bodySmall,
                      ),
                    Text(
                      [
                        ?a.actorName,
                        _when.format(a.createdAt.toLocal()),
                      ].join(' · '),
                      style: text.labelSmall,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  static String _activityTitle(OpportunityActivity a) => switch (a.kind) {
    ActivityKind.stageChanged =>
      a.fromStageName == null
          ? 'Mudou para ${a.toStageName ?? 'outra etapa'}'
          : 'De ${a.fromStageName} para ${a.toStageName ?? 'outra etapa'}',
    _ => a.kind.label,
  };

  Future<void> _addActivity() async {
    final body = _note.text.trim();
    if (body.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Descreva a atividade.')));
      return;
    }
    final ok = await _run(
      () => ref
          .read(pipelineRepositoryProvider)
          .addActivity(widget.opportunity.opportunityId, _kind, body),
      'Atividade registrada.',
    );
    if (ok) _note.clear();
  }

  Future<void> _whatsApp() async {
    final o = widget.opportunity;
    try {
      final customer = await ref.read(
        customerDetailProvider(o.customerId).future,
      );
      if (!mounted) return;
      await whatsAppToCustomer(
        context,
        ref,
        customer,
        opportunityId: o.opportunityId,
      );
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(problemMessage(e))));
      }
    }
  }

  Future<void> _lose() async {
    final result = await showDialog<(LostReason, String?)>(
      context: context,
      builder: (_) => const _LoseDialog(),
    );
    if (result == null || !mounted) return;
    await _run(
      () => ref
          .read(pipelineRepositoryProvider)
          .lose(widget.opportunity.opportunityId, result.$1, result.$2),
      'Oportunidade perdida.',
    );
  }

  Future<bool> _run(Future<Opportunity> Function() action, String done) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return true;
      refreshPipeline(ref, opportunityId: widget.opportunity.opportunityId);
      messenger.showSnackBar(SnackBar(content: Text(done)));
      return true;
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
      return false;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

class _LoseDialog extends StatefulWidget {
  const _LoseDialog();

  @override
  State<_LoseDialog> createState() => _LoseDialogState();
}

class _LoseDialogState extends State<_LoseDialog> {
  LostReason? _reason;
  final _note = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Por que perdeu?'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RadioGroup<LostReason>(
            groupValue: _reason,
            onChanged: (v) => setState(() => _reason = v),
            child: Column(
              children: [
                for (final r in LostReason.values)
                  RadioListTile<LostReason>(value: r, title: Text(r.label)),
              ],
            ),
          ),
          TextField(
            controller: _note,
            maxLength: 500,
            decoration: InputDecoration(
              labelText: _reason == LostReason.other
                  ? 'Explique'
                  : 'Detalhes (opcional)',
            ),
          ),
          if (_error != null)
            Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Voltar'),
      ),
      FilledButton(
        onPressed: () {
          final note = _note.text.trim();
          if (_reason == null) {
            setState(() => _error = 'Escolha o motivo.');
            return;
          }
          if (_reason == LostReason.other && note.isEmpty) {
            setState(() => _error = 'Explique o motivo.');
            return;
          }
          Navigator.pop(context, (_reason!, note.isEmpty ? null : note));
        },
        child: const Text('Marcar como perdida'),
      ),
    ],
  );
}
