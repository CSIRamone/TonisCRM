import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../application/sales_providers.dart';
import '../domain/sales_models.dart';

/// `/vendas`: vendedor vê as próprias; gerente e admin, todas.
class SalesPage extends ConsumerWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final filter = ref.watch(saleStatusFilterProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendas'),
        actions: [
          TextButton(
            onPressed: () => context.push('/produtos'),
            child: const Text('Produtos'),
          ),
        ],
      ),
      floatingActionButton: session == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push('/vendas/nova'),
              icon: const Icon(Icons.add),
              label: const Text('Nova venda'),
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
                      for (final s in SaleStatus.values) ...[
                        FilterChip(
                          label: Text(s.filterLabel),
                          selected: filter == s,
                          onSelected: (v) => ref
                              .read(saleStatusFilterProvider.notifier)
                              .set(v ? s : null),
                        ),
                        const SizedBox(width: ConcreteSpacing.sm),
                      ],
                    ],
                  ),
                ),
                Expanded(
                  child: switch (ref.watch(saleListControllerProvider)) {
                    AsyncData(value: final list) => _SaleList(list: list),
                    AsyncError(:final error) =>
                      error is ApiProblem && error.code == 'unauthenticated'
                          ? const SignedOutView()
                          : ErrorView(
                              error: error,
                              onRetry: () =>
                                  ref.invalidate(saleListControllerProvider),
                            ),
                    _ => const LoadingView(),
                  },
                ),
              ],
            ),
    );
  }
}

class _SaleList extends ConsumerWidget {
  const _SaleList({required this.list});

  final SaleList list;

  static final _date = DateFormat('dd/MM/yyyy', 'pt_BR');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (list.items.isEmpty) {
      return const MessageView(
        title: 'Nenhuma venda',
        detail: 'Monte a primeira venda com os produtos do catálogo.',
      );
    }
    final text = Theme.of(context).textTheme;
    return RefreshIndicator(
      onRefresh: () => ref.refresh(saleListControllerProvider.future),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          ConcreteSpacing.md,
          0,
          ConcreteSpacing.md,
          96,
        ),
        itemCount: list.items.length + (list.hasMore ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: ConcreteSpacing.sm),
        itemBuilder: (context, i) {
          if (i == list.items.length) {
            return Center(
              child: list.loadingMore
                  ? const CircularProgressIndicator()
                  : OutlinedButton(
                      onPressed: () async {
                        try {
                          await ref
                              .read(saleListControllerProvider.notifier)
                              .loadMore();
                        } on Object catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(problemMessage(e))),
                            );
                          }
                        }
                      },
                      child: const Text('Carregar mais'),
                    ),
            );
          }
          final s = list.items[i];
          return InkWell(
            onTap: () => context.push('/vendas/${s.saleId}'),
            child: ConcreteBlock(
              marked: s.status == SaleStatus.draft,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Venda nº ${s.number} · ${s.customerName}',
                          style: text.titleMedium,
                        ),
                        Text(
                          '${s.status.label} · ${_date.format((s.closedAt ?? s.createdAt).toLocal())}',
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Text(s.total.format(), style: text.titleSmall),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
