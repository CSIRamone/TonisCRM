import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../customer/application/customer_providers.dart';
import '../../customer/data/customer_repository.dart';
import '../../customer/domain/customer_models.dart';
import '../application/sales_providers.dart';
import '../domain/sales_models.dart';

/// `/vendas/:id/editar`: carrega o rascunho e abre o formulário.
class SaleEditPage extends ConsumerWidget {
  const SaleEditPage({super.key, required this.saleId});

  final String saleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(saleDetailProvider(saleId))) {
        AsyncData(value: final sale) => SaleFormPage(initial: sale),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Editar venda')),
          body: ErrorView(
            error: error,
            onRetry: () => ref.invalidate(saleDetailProvider(saleId)),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

/// Rascunho de venda. O app manda produtos, quantidades, desconto e frete; preço, impostos e
/// total são calculados pelo servidor ao salvar.
class SaleFormPage extends ConsumerStatefulWidget {
  const SaleFormPage({super.key, this.initial});

  final Sale? initial;

  @override
  ConsumerState<SaleFormPage> createState() => _SaleFormPageState();
}

class _Line {
  _Line(this.product, String quantity)
    : quantity = TextEditingController(text: quantity);

  final Product product;
  final TextEditingController quantity;
}

class _SaleFormPageState extends ConsumerState<SaleFormPage> {
  late String? _customerId = widget.initial?.customerId;
  late String? _customerName = widget.initial?.customerName;
  final List<_Line> _lines = [];
  late final _discount = TextEditingController(
    text: (widget.initial?.discountBps ?? 0) == 0
        ? ''
        : SalesInput.formatBps(widget.initial!.discountBps).replaceAll('%', ''),
  );
  late final _freight = TextEditingController(
    text: (widget.initial?.freight.cents ?? 0) == 0
        ? ''
        : SalesInput.formatCents(widget.initial!.freight.cents),
  );
  late final _notes = TextEditingController(text: widget.initial?.notes);
  bool _busy = false;
  String? _error;
  String? _sentPayload;
  String? _idempotencyKey;

  bool get _editing => widget.initial != null;

  @override
  void initState() {
    super.initState();
    // Itens salvos viram linhas com um produto "de cópia": ao salvar, o servidor pega o preço atual.
    for (final i in widget.initial?.items ?? const <SaleItem>[]) {
      _lines.add(
        _Line(
          Product(
            productId: i.productId,
            name: i.productName,
            unit: i.unit,
            price: i.unitPrice,
            taxBps: i.taxBps,
            version: 0,
            archived: false,
          ),
          SalesInput.formatQuantity(i.quantity),
        ),
      );
    }
  }

  @override
  void dispose() {
    for (final l in _lines) {
      l.quantity.dispose();
    }
    _discount.dispose();
    _freight.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _editing ? 'Venda nº ${widget.initial!.number}' : 'Nova venda',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text('Cliente', style: text.labelLarge),
          const SizedBox(height: ConcreteSpacing.xs),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickCustomer,
            icon: const Icon(Icons.person_search),
            label: Text(_customerName ?? 'Escolher cliente'),
          ),
          const SizedBox(height: ConcreteSpacing.lg),
          Text('Itens', style: text.labelLarge),
          for (final (i, l) in _lines.indexed)
            Padding(
              padding: const EdgeInsets.only(top: ConcreteSpacing.sm),
              child: ConcreteBlock(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.product.name, style: text.titleSmall),
                          Text(
                            '${l.product.price.format()}/${l.product.unit} (preço atual ao salvar)',
                            style: text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 96,
                      child: TextField(
                        key: ValueKey('qty-$i'),
                        controller: l.quantity,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Qtd.',
                          suffixText: l.product.unit,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remover item',
                      onPressed: _busy
                          ? null
                          : () => setState(() {
                              _lines.removeAt(i).quantity.dispose();
                            }),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: ConcreteSpacing.sm),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pickProduct,
            icon: const Icon(Icons.add),
            label: const Text('Adicionar produto'),
          ),
          const SizedBox(height: ConcreteSpacing.lg),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _discount,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Desconto',
                    suffixText: '%',
                  ),
                ),
              ),
              const SizedBox(width: ConcreteSpacing.md),
              Expanded(
                child: TextField(
                  controller: _freight,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Frete',
                    prefixText: r'R$ ',
                  ),
                ),
              ),
            ],
          ),
          TextField(
            controller: _notes,
            maxLines: 3,
            maxLength: 2000,
            decoration: const InputDecoration(labelText: 'Observações'),
          ),
          Text(
            'Preços, impostos e total são calculados ao salvar.',
            style: text.bodySmall,
          ),
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
          ],
          const SizedBox(height: ConcreteSpacing.md),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: Text(_busy ? 'Salvando...' : 'Salvar rascunho'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickCustomer() async {
    final picked = await showDialog<CustomerSummary>(
      context: context,
      builder: (_) => const _CustomerPicker(),
    );
    if (picked != null && mounted) {
      setState(() {
        _customerId = picked.customerId;
        _customerName = picked.name;
      });
    }
  }

  Future<void> _pickProduct() async {
    final picked = await showDialog<Product>(
      context: context,
      builder: (_) => const _ProductPicker(),
    );
    if (picked != null && mounted) {
      setState(() => _lines.add(_Line(picked, '1')));
    }
  }

  Future<void> _save() async {
    final customerId = _customerId;
    if (customerId == null) {
      setState(() => _error = 'Escolha o cliente.');
      return;
    }
    for (final l in _lines) {
      if (SalesInput.quantity(l.quantity.text) == null) {
        setState(
          () => _error =
              'Quantidade inválida em ${l.product.name} (até 3 casas, ex. 1,5).',
        );
        return;
      }
    }
    final discount = SalesInput.bps(_discount.text);
    if (discount == null) {
      setState(() => _error = 'Desconto entre 0 e 100%, ex. 5,5.');
      return;
    }
    final freight = SalesInput.cents(_freight.text);
    if (freight == null) {
      setState(() => _error = 'Frete inválido, ex. 25,00.');
      return;
    }
    final notes = _notes.text.trim();
    final draft = SaleDraft(
      customerId: customerId,
      lines: [
        for (final l in _lines)
          SaleLineDraft(product: l.product, quantity: l.quantity.text),
      ],
      discountBps: discount,
      freightCents: freight,
      notes: notes.isEmpty ? null : notes,
    );
    setState(() {
      _busy = true;
      _error = null;
    });
    final repo = ref.read(salesRepositoryProvider);
    try {
      final Sale saved;
      if (_editing) {
        saved = await repo.update(
          widget.initial!.saleId,
          draft,
          widget.initial!.version,
        );
      } else {
        final payload = jsonEncode(draft.toJson());
        if (payload != _sentPayload) {
          _sentPayload = payload;
          _idempotencyKey = newIdempotencyKey();
        }
        saved = await repo.create(draft, idempotencyKey: _idempotencyKey!);
      }
      if (!mounted) return;
      refreshSales(ref, saleId: saved.saleId);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Rascunho salvo.')));
      if (_editing) {
        context.pop();
      } else {
        context.pushReplacement('/vendas/${saved.saleId}');
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = problemMessage(e);
        });
      }
    }
  }
}

/// Busca na carteira visível (vendedor: só os próprios clientes).
class _CustomerPicker extends ConsumerStatefulWidget {
  const _CustomerPicker();

  @override
  ConsumerState<_CustomerPicker> createState() => _CustomerPickerState();
}

class _CustomerPickerState extends ConsumerState<_CustomerPicker> {
  Timer? _debounce;
  String _search = '';

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(customerRepositoryProvider);
    return _PickerDialog<CustomerSummary>(
      title: 'Escolher cliente',
      hint: 'Nome, CPF/CNPJ, telefone',
      onSearch: (t) {
        _debounce?.cancel();
        _debounce = Timer(const Duration(milliseconds: 350), () {
          if (mounted) setState(() => _search = t);
        });
      },
      load: repo.list(CustomerQuery(search: _search)).then((p) => p.items),
      loadKey: _search,
      label: (c) => c.name,
      subtitle: (c) => c.tradeName,
    );
  }
}

class _ProductPicker extends ConsumerStatefulWidget {
  const _ProductPicker();

  @override
  ConsumerState<_ProductPicker> createState() => _ProductPickerState();
}

class _ProductPickerState extends ConsumerState<_ProductPicker> {
  Timer? _debounce;
  String _search = '';

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(salesRepositoryProvider);
    return _PickerDialog<Product>(
      title: 'Adicionar produto',
      hint: 'Nome ou código',
      onSearch: (t) {
        _debounce?.cancel();
        _debounce = Timer(const Duration(milliseconds: 350), () {
          if (mounted) setState(() => _search = t);
        });
      },
      load: repo.products(search: _search).then((p) => p.items),
      loadKey: _search,
      label: (p) => p.name,
      subtitle: (p) => '${p.price.format()}/${p.unit}',
    );
  }
}

class _PickerDialog<T> extends StatefulWidget {
  const _PickerDialog({
    super.key,
    required this.title,
    required this.hint,
    required this.onSearch,
    required this.load,
    required this.loadKey,
    required this.label,
    required this.subtitle,
  });

  final String title;
  final String hint;
  final ValueChanged<String> onSearch;
  final Future<List<T>> load;
  final String loadKey;
  final String Function(T) label;
  final String? Function(T) subtitle;

  @override
  State<_PickerDialog<T>> createState() => _PickerDialogState<T>();
}

class _PickerDialogState<T> extends State<_PickerDialog<T>> {
  late Future<List<T>> _future = widget.load;

  @override
  void didUpdateWidget(_PickerDialog<T> old) {
    super.didUpdateWidget(old);
    if (old.loadKey != widget.loadKey) _future = widget.load;
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: SizedBox(
      width: 400,
      height: 420,
      child: Column(
        children: [
          TextField(
            autofocus: true,
            onChanged: widget.onSearch,
            decoration: InputDecoration(
              labelText: 'Buscar',
              hintText: widget.hint,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<T>>(
              future: _future,
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(child: Text(problemMessage(snap.error!)));
                }
                final items = snap.data;
                if (items == null) return const LoadingView();
                if (items.isEmpty) {
                  return const Center(child: Text('Nada encontrado.'));
                }
                return ListView(
                  children: [
                    for (final item in items)
                      ListTile(
                        title: Text(widget.label(item)),
                        subtitle: switch (widget.subtitle(item)) {
                          final String s => Text(s),
                          null => null,
                        },
                        onTap: () => Navigator.pop(context, item),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Voltar'),
      ),
    ],
  );
}
