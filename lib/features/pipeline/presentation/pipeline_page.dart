import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../application/pipeline_providers.dart';
import '../domain/pipeline_models.dart';

final _date = DateFormat('dd/MM/yyyy', 'pt_BR');

/// `/funil`: quadro das oportunidades em aberto por etapa; ganhas e perdidas em lista.
class PipelinePage extends ConsumerStatefulWidget {
  const PipelinePage({super.key});

  @override
  ConsumerState<PipelinePage> createState() => _PipelinePageState();
}

class _PipelinePageState extends ConsumerState<PipelinePage> {
  OpportunityStatus _view = OpportunityStatus.open;

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider);
    final viewer = ref.watch(pipelineViewerProvider).value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Funil'),
        actions: [
          if (viewer?.canConfigureStages ?? false)
            TextButton(
              onPressed: () => context.push('/funil/etapas'),
              child: const Text('Etapas'),
            ),
        ],
      ),
      floatingActionButton: session == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push('/funil/nova'),
              icon: const Icon(Icons.add),
              label: const Text('Nova oportunidade'),
            ),
      body: session == null
          ? const SignedOutView()
          : Column(
              children: [
                SizedBox(
                  height: 56,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: ConcreteSpacing.md,
                      vertical: ConcreteSpacing.sm,
                    ),
                    children: [
                      for (final s in OpportunityStatus.values) ...[
                        ChoiceChip(
                          label: Text(s.filterLabel),
                          selected: _view == s,
                          onSelected: (_) => setState(() => _view = s),
                        ),
                        const SizedBox(width: ConcreteSpacing.sm),
                      ],
                    ],
                  ),
                ),
                Expanded(
                  child: _view == OpportunityStatus.open
                      ? _BoardView(viewer: viewer)
                      : _ClosedList(status: _view, viewer: viewer),
                ),
              ],
            ),
    );
  }
}

class _BoardView extends ConsumerWidget {
  const _BoardView({required this.viewer});

  final PipelineViewer? viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) => switch (ref.watch(
    pipelineBoardProvider,
  )) {
    AsyncData(value: final board) => Column(
      children: [
        if (board.truncated)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: ConcreteSpacing.md),
            child: Text('Mostrando as 500 primeiras oportunidades em aberto.'),
          ),
        Expanded(
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(
              ConcreteSpacing.md,
              0,
              ConcreteSpacing.md,
              96,
            ),
            children: [
              for (final c in board.columns)
                _StageColumn(column: c, stages: board.stages, viewer: viewer),
            ],
          ),
        ),
      ],
    ),
    AsyncError(:final error) =>
      error is ApiProblem && error.code == 'unauthenticated'
          ? const SignedOutView()
          : ErrorView(
              error: error,
              onRetry: () => ref.invalidate(pipelineBoardProvider),
            ),
    _ => const LoadingView(),
  };
}

/// Coluna do quadro. Aceita cartões arrastados de outras etapas.
class _StageColumn extends ConsumerWidget {
  const _StageColumn({
    required this.column,
    required this.stages,
    required this.viewer,
  });

  final BoardColumn column;
  final List<PipelineStage> stages;
  final PipelineViewer? viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return DragTarget<OpportunitySummary>(
      onWillAcceptWithDetails: (d) => d.data.stageId != column.stage.stageId,
      onAcceptWithDetails: (d) =>
          moveOpportunity(context, ref, d.data.opportunityId, column.stage),
      builder: (context, candidates, _) => Container(
        width: 280,
        margin: const EdgeInsets.only(right: ConcreteSpacing.md),
        decoration: BoxDecoration(
          color: candidates.isEmpty
              ? null
              : Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(column.stage.name, style: text.titleMedium),
            ),
            Text(
              '${column.count} · ${column.estimatedTotal.format()}',
              style: text.bodySmall,
            ),
            const SizedBox(height: ConcreteSpacing.sm),
            Expanded(
              child: column.opportunities.isEmpty
                  ? Text('Nenhuma oportunidade.', style: text.bodySmall)
                  : ListView.separated(
                      itemCount: column.opportunities.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: ConcreteSpacing.sm),
                      itemBuilder: (context, i) {
                        final o = column.opportunities[i];
                        final card = _Card(
                          opportunity: o,
                          stages: stages,
                          viewer: viewer,
                        );
                        return LongPressDraggable<OpportunitySummary>(
                          data: o,
                          feedback: Material(
                            child: SizedBox(width: 260, child: card),
                          ),
                          childWhenDragging: Opacity(opacity: 0.4, child: card),
                          child: card,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends ConsumerWidget {
  const _Card({
    required this.opportunity,
    required this.stages,
    required this.viewer,
  });

  final OpportunitySummary opportunity;
  final List<PipelineStage> stages;
  final PipelineViewer? viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = opportunity;
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: () => context.push('/funil/${o.opportunityId}'),
      child: ConcreteBlock(
        padding: const EdgeInsets.all(ConcreteSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(o.title, style: text.titleSmall),
                  if (o.customerName != null)
                    Text(o.customerName!, style: text.bodySmall),
                  Text(
                    [
                      o.estimated.format(),
                      if (o.expectedCloseDate != null)
                        'prev. ${_date.format(o.expectedCloseDate!)}',
                    ].join(' · '),
                    style: text.bodySmall,
                  ),
                  if ((viewer?.seesEveryone ?? false) && o.ownerName != null)
                    Text(o.ownerName!, style: text.labelSmall),
                ],
              ),
            ),
            PopupMenuButton<PipelineStage>(
              tooltip: 'Mover ${o.title}',
              icon: const Icon(Icons.more_vert),
              onSelected: (s) =>
                  moveOpportunity(context, ref, o.opportunityId, s),
              itemBuilder: (_) => [
                for (final s in stages)
                  if (s.stageId != o.stageId)
                    PopupMenuItem(
                      value: s,
                      child: Text('Mover para ${s.name}'),
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Muda a etapa e relê o quadro; erro vira aviso.
Future<void> moveOpportunity(
  BuildContext context,
  WidgetRef ref,
  String opportunityId,
  PipelineStage stage,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await ref
        .read(pipelineRepositoryProvider)
        .move(opportunityId, stage.stageId);
    refreshPipeline(ref, opportunityId: opportunityId);
    messenger.showSnackBar(
      SnackBar(content: Text('Movida para ${stage.name}.')),
    );
  } on Object catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
  }
}

class _ClosedList extends ConsumerWidget {
  const _ClosedList({required this.status, required this.viewer});

  final OpportunityStatus status;
  final PipelineViewer? viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return switch (ref.watch(closedOpportunitiesProvider(status))) {
      AsyncData(value: final page) when page.items.isEmpty => MessageView(
        title: status == OpportunityStatus.won
            ? 'Nenhuma oportunidade ganha'
            : 'Nenhuma oportunidade perdida',
      ),
      AsyncData(value: final page) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          ConcreteSpacing.md,
          0,
          ConcreteSpacing.md,
          96,
        ),
        itemCount: page.items.length,
        separatorBuilder: (_, _) => const SizedBox(height: ConcreteSpacing.sm),
        itemBuilder: (context, i) {
          final o = page.items[i];
          return InkWell(
            onTap: () => context.push('/funil/${o.opportunityId}'),
            child: ConcreteBlock(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(o.title, style: text.titleMedium),
                        Text(
                          [
                            ?o.customerName,
                            if (viewer?.seesEveryone ?? false) ?o.ownerName,
                          ].join(' · '),
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Text(o.estimated.format(), style: text.titleSmall),
                ],
              ),
            ),
          );
        },
      ),
      AsyncError(:final error) => ErrorView(
        error: error,
        onRetry: () => ref.invalidate(closedOpportunitiesProvider(status)),
      ),
      _ => const LoadingView(),
    };
  }
}
