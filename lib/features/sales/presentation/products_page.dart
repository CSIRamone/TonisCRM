import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../application/sales_providers.dart';
import '../domain/sales_models.dart';

/// `/produtos`: catálogo. Todos consultam; só admin cadastra e altera.
class ProductsPage extends ConsumerStatefulWidget {
  const ProductsPage({super.key});

  @override
  ConsumerState<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends ConsumerState<ProductsPage> {
  final _search = TextEditingController();
  Timer? _debounce;
  ProductQuery _query = const ProductQuery();

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) {
        setState(
          () => _query = ProductQuery(search: text, archived: _query.archived),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider);
    final canEdit =
        ref.watch(salesViewerProvider).value?.canEditCatalog ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Produtos')),
      floatingActionButton: session == null || !canEdit
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _edit(null),
              icon: const Icon(Icons.add),
              label: const Text('Novo produto'),
            ),
      body: session == null
          ? const SignedOutView()
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(ConcreteSpacing.md),
                  child: TextField(
                    controller: _search,
                    onChanged: _onSearch,
                    decoration: const InputDecoration(
                      labelText: 'Buscar',
                      hintText: 'Nome ou código',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                if (canEdit)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ConcreteSpacing.md,
                      ),
                      child: FilterChip(
                        label: const Text('Arquivados'),
                        selected: _query.archived,
                        onSelected: (v) => setState(
                          () => _query = ProductQuery(
                            search: _query.search,
                            archived: v,
                          ),
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  child: switch (ref.watch(productListProvider(_query))) {
                    AsyncData(value: final page) => _list(page, canEdit),
                    AsyncError(:final error) => ErrorView(
                      error: error,
                      onRetry: () =>
                          ref.invalidate(productListProvider(_query)),
                    ),
                    _ => const LoadingView(),
                  },
                ),
              ],
            ),
    );
  }

  Widget _list(ProductPage page, bool canEdit) {
    if (page.items.isEmpty) {
      return MessageView(
        title: _query.search.trim().isEmpty
            ? 'Nenhum produto ainda'
            : 'Nenhum produto encontrado',
        detail: canEdit && _query.search.trim().isEmpty
            ? 'Cadastre os produtos para montar as vendas.'
            : null,
      );
    }
    final text = Theme.of(context).textTheme;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        ConcreteSpacing.md,
        ConcreteSpacing.sm,
        ConcreteSpacing.md,
        96,
      ),
      itemCount: page.items.length,
      separatorBuilder: (_, _) => const SizedBox(height: ConcreteSpacing.sm),
      itemBuilder: (context, i) {
        final p = page.items[i];
        return InkWell(
          onTap: canEdit ? () => _edit(p) : null,
          child: ConcreteBlock(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.name, style: text.titleMedium),
                      Text(
                        [
                          if (p.sku != null) p.sku!,
                          p.unit,
                          if (p.taxBps > 0)
                            'imposto ${SalesInput.formatBps(p.taxBps)}',
                        ].join(' · '),
                        style: text.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text('${p.price.format()}/${p.unit}', style: text.titleSmall),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _edit(Product? product) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => ProductDialog(initial: product),
    );
    if (saved == true && mounted) ref.invalidate(productListProvider);
  }
}

/// Cadastro e edição de produto (admin). O preço vira o novo preço das próximas vendas.
class ProductDialog extends ConsumerStatefulWidget {
  const ProductDialog({super.key, this.initial});

  final Product? initial;

  @override
  ConsumerState<ProductDialog> createState() => _ProductDialogState();
}

class _ProductDialogState extends ConsumerState<ProductDialog> {
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _sku = TextEditingController(text: widget.initial?.sku);
  late final _unit = TextEditingController(text: widget.initial?.unit ?? 'UN');
  late final _price = TextEditingController(
    text: widget.initial == null
        ? ''
        : SalesInput.formatCents(widget.initial!.price.cents),
  );
  late final _tax = TextEditingController(
    text: widget.initial == null || widget.initial!.taxBps == 0
        ? ''
        : SalesInput.formatBps(widget.initial!.taxBps).replaceAll('%', ''),
  );
  bool _busy = false;
  String? _error;
  String? _sentPayload;
  String? _idempotencyKey;

  @override
  void dispose() {
    for (final c in [_name, _sku, _unit, _price, _tax]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.initial;
    return AlertDialog(
      title: Text(p == null ? 'Novo produto' : 'Editar produto'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
            TextField(
              controller: _sku,
              decoration: const InputDecoration(labelText: 'Código (opcional)'),
            ),
            TextField(
              controller: _unit,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Unidade',
                hintText: 'UN, KG, CX...',
              ),
            ),
            TextField(
              controller: _price,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Preço',
                prefixText: r'R$ ',
              ),
            ),
            TextField(
              controller: _tax,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Imposto (opcional)',
                suffixText: '%',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: ConcreteSpacing.md),
              Text(
                _error!,
                style: const TextStyle(color: ConcreteColors.danger),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (p != null)
          TextButton(
            onPressed: _busy ? null : _toggleArchived,
            child: Text(p.archived ? 'Desarquivar' : 'Arquivar'),
          ),
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Voltar'),
        ),
        FilledButton(
          onPressed: _busy ? null : _save,
          child: const Text('Salvar'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    final price = SalesInput.cents(_price.text);
    final tax = SalesInput.bps(_tax.text);
    if (price == null || _price.text.trim().isEmpty) {
      setState(() => _error = 'Informe o preço, ex. 12,50.');
      return;
    }
    if (tax == null) {
      setState(() => _error = 'Imposto entre 0 e 100%, ex. 9,25.');
      return;
    }
    final sku = _sku.text.trim();
    final draft = ProductDraft(
      sku: sku.isEmpty ? null : sku,
      name: _name.text.trim(),
      unit: _unit.text.trim().toUpperCase(),
      priceCents: price,
      taxBps: tax,
    );
    setState(() {
      _busy = true;
      _error = null;
    });
    final repo = ref.read(salesRepositoryProvider);
    try {
      final p = widget.initial;
      if (p == null) {
        final payload = jsonEncode(draft.toJson());
        if (payload != _sentPayload) {
          _sentPayload = payload;
          _idempotencyKey = newIdempotencyKey();
        }
        await repo.createProduct(draft, idempotencyKey: _idempotencyKey!);
      } else {
        await repo.updateProduct(p.productId, draft, p.version);
      }
      if (mounted) Navigator.pop(context, true);
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = problemMessage(e);
        });
      }
    }
  }

  Future<void> _toggleArchived() async {
    final p = widget.initial!;
    setState(() => _busy = true);
    try {
      await ref
          .read(salesRepositoryProvider)
          .setProductArchived(p.productId, archived: !p.archived);
      if (mounted) Navigator.pop(context, true);
    } on ApiProblem catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = problemMessage(e);
        });
      }
    }
  }
}
