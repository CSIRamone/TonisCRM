import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/money/money.dart';
import '../../../core/presentation/async_states.dart';
import '../application/dashboard_providers.dart';
import '../domain/dashboard_models.dart';

String monthTitle(Month m) {
  final s = DateFormat(
    "MMMM 'de' y",
    'pt_BR',
  ).format(DateTime(m.year, m.month));
  return s[0].toUpperCase() + s.substring(1);
}

/// Seletor de mês (anterior / próximo / atual), comum ao painel e às metas.
class MonthBar extends ConsumerWidget {
  const MonthBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(dashboardMonthProvider);
    final current = Month.of(ref.watch(dashboardNowProvider)());
    final ctl = ref.read(dashboardMonthProvider.notifier);
    return Row(
      children: [
        IconButton(
          tooltip: 'Mês anterior',
          onPressed: () => ctl.shift(-1),
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: Text(
            monthTitle(month),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        IconButton(
          tooltip: 'Próximo mês',
          onPressed: month.compareTo(current.shift(12)) < 0
              ? () => ctl.shift(1)
              : null,
          icon: const Icon(Icons.chevron_right),
        ),
        if (month != current)
          TextButton(onPressed: ctl.current, child: const Text('Mês atual')),
      ],
    );
  }
}

/// `/painel`: o mês em números (calculados no servidor). Vendedor vê os próprios; gerente e
/// admin, a equipe. O ranking mostra só vendas e % da meta.
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(dashboardProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel'),
        actions: [
          if (data.value?.goalsEnabled ?? false)
            TextButton(
              onPressed: () => context.push('/painel/metas'),
              child: const Text('Metas'),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(dashboardProvider.future),
        child: ListView(
          padding: const EdgeInsets.all(ConcreteSpacing.md),
          children: [
            const MonthBar(),
            const SizedBox(height: ConcreteSpacing.sm),
            ...switch (data) {
              AsyncData(:final value) => _content(context, value),
              AsyncError(:final error) => [
                ErrorView(
                  error: error,
                  onRetry: () => ref.invalidate(dashboardProvider),
                ),
              ],
              _ => [const LoadingView()],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _content(BuildContext context, Dashboard d) {
    final text = Theme.of(context).textTheme;
    final self = d.scope == DashboardScope.self;
    final goal = d.goal;
    Widget section(String title) => Padding(
      padding: const EdgeInsets.only(
        top: ConcreteSpacing.lg,
        bottom: ConcreteSpacing.sm,
      ),
      child: Text(title.toUpperCase(), style: text.labelMedium),
    );
    return [
      Text(self ? 'Seus números' : 'Números da equipe', style: text.bodySmall),
      const SizedBox(height: ConcreteSpacing.sm),
      MetricTile(
        label: 'Vendido no mês',
        value: d.sales.amount.format(),
        note:
            '${_count(d.sales.count, 'venda', 'vendas')} · '
            '${_compare(d.sales.amount, d.previousMonth.amount)}',
        marked: true,
      ),
      if (goal != null) ...[
        const SizedBox(height: ConcreteSpacing.sm),
        _GoalBlock(goal: goal, team: !self),
      ],
      const SizedBox(height: ConcreteSpacing.sm),
      Row(
        children: [
          Expanded(
            child: MetricTile(
              label: 'Comissão pendente',
              value: d.commission.pending.format(),
            ),
          ),
          const SizedBox(width: ConcreteSpacing.sm),
          Expanded(
            child: MetricTile(
              label: 'Comissão aprovada',
              value: d.commission.approved.format(),
            ),
          ),
        ],
      ),
      section('Funil'),
      Row(
        children: [
          Expanded(
            child: MetricTile(
              label: 'Ganhas no mês',
              value: '${d.opportunitiesClosed.wonCount}',
              note: d.opportunitiesClosed.wonEstimated.format(),
            ),
          ),
          const SizedBox(width: ConcreteSpacing.sm),
          Expanded(
            child: MetricTile(
              label: 'Perdidas no mês',
              value: '${d.opportunitiesClosed.lostCount}',
              note: d.opportunitiesClosed.lostEstimated.format(),
            ),
          ),
        ],
      ),
      const SizedBox(height: ConcreteSpacing.sm),
      Text('Abertas hoje, por etapa', style: text.bodySmall),
      for (final s in d.openByStage)
        Padding(
          padding: const EdgeInsets.only(top: ConcreteSpacing.xs),
          child: Row(
            children: [
              Expanded(child: Text(s.name)),
              Text('${s.count}  ·  '),
              MoneyText(s.estimated),
            ],
          ),
        ),
      section('Ranking do mês'),
      if (d.ranking.every((r) => r.count == 0))
        const Text('Ninguém fechou venda neste mês ainda.'),
      for (final r in d.ranking)
        Padding(
          padding: const EdgeInsets.only(bottom: ConcreteSpacing.xs),
          child: ConcreteBlock(
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  child: Text('${r.position}º', style: text.titleMedium),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.name, style: text.titleSmall),
                      Text(
                        r.percent == null
                            ? _count(r.count, 'venda', 'vendas')
                            : '${_count(r.count, 'venda', 'vendas')} · ${r.percent}% da meta',
                        style: text.bodySmall,
                      ),
                    ],
                  ),
                ),
                MoneyText(r.amount),
              ],
            ),
          ),
        ),
    ];
  }

  static String _count(int n, String one, String many) =>
      n == 1 ? '1 $one' : '$n $many';

  static String _compare(Money now, Money before) {
    if (before.cents == 0) {
      return now.cents == 0
          ? 'igual ao mês anterior'
          : 'mês anterior sem vendas';
    }
    final pct = ((now.cents - before.cents) * 100 / before.cents).round();
    if (pct == 0) return 'igual ao mês anterior';
    return pct > 0
        ? '+$pct% sobre o mês anterior'
        : '$pct% sobre o mês anterior';
  }
}

class _GoalBlock extends StatelessWidget {
  const _GoalBlock({required this.goal, required this.team});

  final GoalProgress goal;
  final bool team;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final target = goal.target;
    final pct = goal.percent;
    return Semantics(
      container: true,
      label: target == null
          ? 'Sem meta neste mês'
          : 'Meta ${target.format()}, realizado ${pct ?? 0}%',
      excludeSemantics: true,
      child: ConcreteBlock(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              (team ? 'Meta da equipe' : 'Sua meta').toUpperCase(),
              style: text.labelSmall,
            ),
            const SizedBox(height: ConcreteSpacing.xs),
            if (target == null)
              const Text('Sem meta definida para este mês.')
            else ...[
              Text(
                '${pct ?? 0}% de ${target.format()}',
                style: text.titleMedium,
              ),
              const SizedBox(height: ConcreteSpacing.xs),
              LinearProgressIndicator(
                value: ((pct ?? 0) / 100).clamp(0, 1).toDouble(),
                minHeight: 8,
              ),
              const SizedBox(height: ConcreteSpacing.xs),
              Text(
                (target - goal.achieved).isNegative || target == goal.achieved
                    ? 'Meta batida.'
                    : 'Faltam ${(target - goal.achieved).format()}.',
                style: text.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
