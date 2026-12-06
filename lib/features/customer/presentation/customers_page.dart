import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../auth/presentation/step_up.dart';
import '../../team/domain/team_view.dart';
import '../application/customer_providers.dart';
import '../../../core/document/documents.dart';

/// `/clientes`: carteira. Vendedor vê só a sua; gerente e admin veem todas.
class CustomersPage extends ConsumerStatefulWidget {
  const CustomersPage({super.key});

  @override
  ConsumerState<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends ConsumerState<CustomersPage> {
  late final TextEditingController _search = TextEditingController(
    text: ref.read(customerQueryControllerProvider).search,
  );
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 350),
      () => ref.read(customerQueryControllerProvider.notifier).search(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider);
    final viewer = ref.watch(customerViewerProvider).value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes'),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Mais ações',
            onSelected: (v) => switch (v) {
              'import' => context.push('/clientes/importar'),
              'transfer' => _transfer(viewer!),
              _ => null,
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'import',
                child: Text('Importar planilha'),
              ),
              if (viewer?.canReassign ?? false)
                const PopupMenuItem(
                  value: 'transfer',
                  child: Text('Transferir carteira'),
                ),
            ],
          ),
        ],
      ),
      floatingActionButton: session == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push('/clientes/novo'),
              icon: const Icon(Icons.add),
              label: const Text('Novo cliente'),
            ),
      body: session == null
          ? const SignedOutView()
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    ConcreteSpacing.md,
                    ConcreteSpacing.md,
                    ConcreteSpacing.md,
                    0,
                  ),
                  child: TextField(
                    controller: _search,
                    onChanged: _onSearch,
                    textInputAction: TextInputAction.search,
                    decoration: const InputDecoration(
                      labelText: 'Buscar',
                      hintText: 'Nome, CPF/CNPJ, telefone, e-mail',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                const _Filters(),
                Expanded(
                  child: switch (ref.watch(customerListControllerProvider)) {
                    AsyncData(value: final list) => _CustomerList(
                      list: list,
                      viewer: viewer,
                    ),
                    AsyncError(:final error) =>
                      error is ApiProblem && error.code == 'unauthenticated'
                          ? const SignedOutView()
                          : ErrorView(
                              error: error,
                              onRetry: () => ref.invalidate(
                                customerListControllerProvider,
                              ),
                            ),
                    _ => const LoadingView(),
                  },
                ),
              ],
            ),
    );
  }

  Future<void> _transfer(CustomerViewer viewer) async {
    final messenger = ScaffoldMessenger.of(context);
    final moved = await showDialog<int>(
      context: context,
      builder: (_) => _TransferDialog(viewer: viewer),
    );
    if (moved == null || !mounted) return;
    refreshCustomers(ref);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          moved == 1
              ? '1 cliente transferido.'
              : '$moved clientes transferidos.',
        ),
      ),
    );
  }
}

class _Filters extends ConsumerWidget {
  const _Filters();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = ref.watch(customerQueryControllerProvider);
    final tags = ref.watch(customerTagsProvider).value ?? const [];
    final notifier = ref.read(customerQueryControllerProvider.notifier);
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: ConcreteSpacing.md,
          vertical: ConcreteSpacing.sm,
        ),
        children: [
          FilterChip(
            label: const Text('Arquivados'),
            selected: q.archived,
            onSelected: (v) => notifier.archived(value: v),
          ),
          for (final t in tags) ...[
            const SizedBox(width: ConcreteSpacing.sm),
            FilterChip(
              label: Text('${t.tag} (${t.count})'),
              selected: q.tag == t.tag,
              onSelected: (v) => notifier.tag(v ? t.tag : null),
            ),
          ],
          if (q.tag != null && !tags.any((t) => t.tag == q.tag)) ...[
            const SizedBox(width: ConcreteSpacing.sm),
            FilterChip(
              label: Text(q.tag!),
              selected: true,
              onSelected: (_) => notifier.tag(null),
            ),
          ],
        ],
      ),
    );
  }
}

class _CustomerList extends ConsumerWidget {
  const _CustomerList({required this.list, required this.viewer});

  final CustomerList list;
  final CustomerViewer? viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final q = ref.watch(customerQueryControllerProvider);
    if (list.items.isEmpty) {
      final filtered = q.search.trim().isNotEmpty || q.tag != null;
      return MessageView(
        title: filtered
            ? 'Nenhum cliente encontrado'
            : q.archived
            ? 'Nenhum cliente arquivado'
            : 'Nenhum cliente ainda',
        detail: filtered || q.archived
            ? 'Mude a busca ou os filtros.'
            : 'Cadastre o primeiro ou importe uma planilha.',
      );
    }
    return RefreshIndicator(
      onRefresh: () => ref.refresh(customerListControllerProvider.future),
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
                              .read(customerListControllerProvider.notifier)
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
          final c = list.items[i];
          final detail = [
            if (c.tradeName != null) c.tradeName!,
            if (c.document != null) Documents.format(c.document!),
            if (c.city != null)
              c.state == null ? c.city! : '${c.city}/${c.state}',
          ].join(' · ');
          return InkWell(
            onTap: () => context.push('/clientes/${c.customerId}'),
            child: ConcreteBlock(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.name, style: text.titleMedium),
                        if (detail.isNotEmpty)
                          Text(detail, style: text.bodySmall),
                        if (viewer?.seesAllPortfolios ?? false)
                          Text(
                            'Responsável: ${viewer!.ownerName(c.ownerId)}',
                            style: text.bodySmall,
                          ),
                        if (c.tags.isNotEmpty)
                          Text(c.tags.join(' · '), style: text.labelSmall),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Passa todos os clientes de um membro para outro (admin, com MFA recente).
class _TransferDialog extends ConsumerStatefulWidget {
  const _TransferDialog({required this.viewer});

  final CustomerViewer viewer;

  @override
  ConsumerState<_TransferDialog> createState() => _TransferDialogState();
}

class _TransferDialogState extends ConsumerState<_TransferDialog> {
  String? _from;
  String? _to;
  bool _busy = false;
  String? _error;

  Future<void> _submit() async {
    final from = _from;
    final to = _to;
    if (from == null || to == null || from == to) {
      setState(() => _error = 'Escolha origem e destino diferentes.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final moved = await withStepUp(
        context,
        ref,
        () => ref.read(customerRepositoryProvider).transfer(from, to),
      );
      if (mounted) Navigator.of(context).pop(moved);
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = problemMessage(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final members = widget.viewer.members;
    DropdownMenuItem<String> item(Member m) =>
        DropdownMenuItem(value: m.memberId, child: Text(m.displayName));
    return AlertDialog(
      title: const Text('Transferir carteira'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Todos os clientes de uma pessoa passam para outra.'),
          const SizedBox(height: ConcreteSpacing.md),
          DropdownButtonFormField<String>(
            initialValue: _from,
            decoration: const InputDecoration(labelText: 'De'),
            items: [for (final m in members) item(m)],
            onChanged: _busy ? null : (v) => setState(() => _from = v),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          DropdownButtonFormField<String>(
            initialValue: _to,
            decoration: const InputDecoration(labelText: 'Para'),
            items: [for (final m in members) item(m)],
            onChanged: _busy ? null : (v) => setState(() => _to = v),
          ),
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: const Text('Transferir'),
        ),
      ],
    );
  }
}
