import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../application/agenda_providers.dart';
import '../domain/agenda_models.dart';

final _time = DateFormat('HH:mm', 'pt_BR');
final _dayTitle = DateFormat("EEEE, d 'de' MMMM", 'pt_BR');
final _shortDay = DateFormat('dd/MM', 'pt_BR');

/// `/pauta`: compromissos do dia; hoje, os atrasados aparecem em cima.
class AgendaPage extends ConsumerWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final day = ref.watch(agendaDayProvider);
    final now = ref.watch(agendaNowProvider)();
    final isToday =
        day.year == now.year && day.month == now.month && day.day == now.day;
    final notifier = ref.read(agendaDayProvider.notifier);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pauta'),
        actions: [
          if (!isToday)
            TextButton(onPressed: notifier.today, child: const Text('Hoje')),
        ],
      ),
      floatingActionButton: session == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push('/pauta/nova', extra: day),
              icon: const Icon(Icons.add),
              label: const Text('Novo compromisso'),
            ),
      body: session == null
          ? const SignedOutView()
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ConcreteSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Dia anterior',
                        onPressed: () => notifier.shift(-1),
                        icon: const Icon(Icons.chevron_left),
                      ),
                      Expanded(
                        child: Text(
                          isToday
                              ? 'Hoje, ${_shortDay.format(day)}'
                              : _dayTitle.format(day),
                          style: text.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Próximo dia',
                        onPressed: () => notifier.shift(1),
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: switch (ref.watch(agendaDayItemsProvider)) {
                    AsyncData(value: final items) => _DayList(
                      items: items,
                      overdue: isToday
                          ? ref.watch(agendaOverdueProvider).value ??
                                const <AgendaItem>[]
                          : const <AgendaItem>[],
                      now: now,
                    ),
                    AsyncError(:final error) =>
                      error is ApiProblem && error.code == 'unauthenticated'
                          ? const SignedOutView()
                          : ErrorView(
                              error: error,
                              onRetry: () =>
                                  ref.invalidate(agendaDayItemsProvider),
                            ),
                    _ => const LoadingView(),
                  },
                ),
              ],
            ),
    );
  }
}

class _DayList extends ConsumerWidget {
  const _DayList({
    required this.items,
    required this.overdue,
    required this.now,
  });

  final List<AgendaItem> items;
  final List<AgendaItem> overdue;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    // Atrasados de dias anteriores (os de hoje já aparecem na lista do dia).
    final startOfDay = DateTime(now.year, now.month, now.day);
    final late = overdue
        .where((i) => i.startsAt.toLocal().isBefore(startOfDay))
        .toList();
    if (items.isEmpty && late.isEmpty) {
      return const MessageView(
        title: 'Nada na pauta',
        detail: 'Agende visitas, ligações, reuniões e tarefas.',
      );
    }
    return RefreshIndicator(
      onRefresh: () async {
        refreshAgenda(ref);
        await ref.read(agendaDayItemsProvider.future);
      },
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          ConcreteSpacing.md,
          0,
          ConcreteSpacing.md,
          96,
        ),
        children: [
          if (late.isNotEmpty) ...[
            Text('Atrasados', style: text.titleSmall),
            for (final i in late) _Tile(item: i, showDate: true, now: now),
            const SizedBox(height: ConcreteSpacing.md),
          ],
          for (final i in items) _Tile(item: i, now: now),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.item, required this.now, this.showDate = false});

  final AgendaItem item;
  final DateTime now;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final start = item.startsAt.toLocal();
    final when = showDate
        ? '${_shortDay.format(start)} ${_time.format(start)}'
        : _time.format(start);
    final late = item.status == AgendaStatus.open && start.isBefore(now);
    return Padding(
      padding: const EdgeInsets.only(top: ConcreteSpacing.sm),
      child: InkWell(
        onTap: () => context.push('/pauta/${item.itemId}'),
        child: ConcreteBlock(
          marked: late,
          child: Row(
            children: [
              SizedBox(
                width: showDate ? 96 : 56,
                child: Text(when, style: text.titleSmall),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: text.titleMedium?.copyWith(
                        decoration: item.status == AgendaStatus.open
                            ? null
                            : TextDecoration.lineThrough,
                      ),
                    ),
                    Text(
                      [
                        item.kind.label,
                        ?item.customerName,
                        if (item.status != AgendaStatus.open) item.status.label,
                        if (item.checkin != null) 'check-in feito',
                      ].join(' · '),
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
