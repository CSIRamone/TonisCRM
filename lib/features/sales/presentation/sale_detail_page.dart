import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../auth/presentation/step_up.dart';
import '../application/sales_providers.dart';
import '../domain/sales_models.dart';

/// `/vendas/:id`: itens e totais do servidor; fechar e cancelar.
class SaleDetailPage extends ConsumerWidget {
  const SaleDetailPage({super.key, required this.saleId});

  final String saleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewer = ref.watch(salesViewerProvider).value;
    return switch (ref.watch(saleDetailProvider(saleId))) {
      AsyncData(value: final sale) => _Detail(sale: sale, viewer: viewer),
      AsyncError(:final error) => Scaffold(
        appBar: AppBar(title: const Text('Venda')),
        body: ErrorView(
          error: error,
          onRetry: () => ref.invalidate(saleDetailProvider(saleId)),
        ),
      ),
      _ => const Scaffold(body: LoadingView()),
    };
  }
}

class _Detail extends ConsumerStatefulWidget {
  const _Detail({required this.sale, required this.viewer});

  final Sale sale;
  final SalesViewer? viewer;

  @override
  ConsumerState<_Detail> createState() => _DetailState();
}

class _DetailState extends ConsumerState<_Detail> {
  static final _date = DateFormat("dd/MM/yyyy 'às' HH:mm", 'pt_BR');
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final sale = widget.sale;
    final text = Theme.of(context).textTheme;
    final draft = sale.status == SaleStatus.draft;
    return Scaffold(
      appBar: AppBar(
        title: Text('Venda nº ${sale.number}'),
        actions: [
          if (draft)
            TextButton(
              onPressed: _busy
                  ? null
                  : () => context.push('/vendas/${sale.saleId}/editar'),
              child: const Text('Editar'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text(sale.customerName, style: text.titleLarge),
          Text(_statusLine(sale), style: text.bodySmall),
          if (sale.cancelReason != null)
            Text('Motivo: ${sale.cancelReason}', style: text.bodySmall),
          const SizedBox(height: ConcreteSpacing.md),
          if (sale.items.isEmpty)
            const Text('Sem itens. Edite o rascunho para adicionar produtos.'),
          for (final i in sale.items)
            Padding(
              padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
              child: ConcreteBlock(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(i.productName, style: text.titleSmall),
                          Text(
                            '${SalesInput.formatQuantity(i.quantity)} ${i.unit} × ${i.unitPrice.format()}',
                            style: text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Text(i.gross.format()),
                  ],
                ),
              ),
            ),
          const SizedBox(height: ConcreteSpacing.sm),
          _row('Produtos', sale.itemsGross.format()),
          _row(
            'Desconto (${SalesInput.formatBps(sale.discountBps)})',
            '− ${sale.discount.format()}',
          ),
          _row('Frete', sale.freight.format()),
          _row('Impostos', sale.taxes.format()),
          const Divider(),
          _row('Total', sale.total.format(), style: text.titleLarge),
          if (sale.notes != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text('Observações', style: text.labelLarge),
            Text(sale.notes!),
          ],
          const SizedBox(height: ConcreteSpacing.lg),
          if (draft)
            FilledButton(
              onPressed: _busy || sale.items.isEmpty ? null : _close,
              child: const Text('Fechar venda'),
            ),
          if (draft && sale.closeRequiresStepUp)
            Padding(
              padding: const EdgeInsets.only(top: ConcreteSpacing.xs),
              child: Text(
                'Venda de valor alto: vai pedir o código do autenticador.',
                style: text.bodySmall,
              ),
            ),
          if (widget.viewer?.canCancel(sale) ?? false) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            OutlinedButton(
              onPressed: _busy ? null : _cancel,
              child: Text(draft ? 'Descartar rascunho' : 'Cancelar venda'),
            ),
          ],
        ],
      ),
    );
  }

  String _statusLine(Sale s) => switch (s.status) {
    SaleStatus.draft => 'Rascunho de ${_date.format(s.createdAt.toLocal())}',
    SaleStatus.closed =>
      'Fechada em ${_date.format(s.closedAt!.toLocal())} · comissão lançada',
    SaleStatus.canceled =>
      'Cancelada em ${_date.format(s.canceledAt!.toLocal())}',
  };

  Widget _row(String label, String value, {TextStyle? style}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style),
      ],
    ),
  );

  Future<void> _close() async {
    final sale = widget.sale;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Fechar a venda nº ${sale.number}?'),
        content: Text(
          'Total ${sale.total.format()}. Depois de fechada, a venda não muda mais e a '
          'comissão é lançada.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Voltar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Fechar venda'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await _run(
      () => ref.read(salesRepositoryProvider).close(sale.saleId),
      'Venda fechada.',
    );
  }

  Future<void> _cancel() async {
    final sale = widget.sale;
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => _CancelDialog(closed: sale.status == SaleStatus.closed),
    );
    if (reason == null || !mounted) return;
    await _run(
      () => ref.read(salesRepositoryProvider).cancel(sale.saleId, reason),
      sale.status == SaleStatus.closed
          ? 'Venda cancelada e comissão estornada.'
          : 'Rascunho descartado.',
    );
  }

  Future<void> _run(Future<Sale> Function() action, String done) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await withStepUp(context, ref, action);
      if (!mounted) return;
      refreshSales(ref, saleId: widget.sale.saleId);
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

class _CancelDialog extends StatefulWidget {
  const _CancelDialog({required this.closed});

  final bool closed;

  @override
  State<_CancelDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<_CancelDialog> {
  final _reason = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.closed ? 'Cancelar a venda?' : 'Descartar o rascunho?'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.closed)
          const Text(
            'A comissão pendente será estornada. Pede o código do autenticador.',
          ),
        TextField(
          controller: _reason,
          maxLength: 500,
          decoration: InputDecoration(labelText: 'Motivo', errorText: _error),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Voltar'),
      ),
      FilledButton(
        onPressed: () {
          final r = _reason.text.trim();
          if (r.length < 5) {
            setState(() => _error = 'Explique em pelo menos 5 caracteres.');
            return;
          }
          Navigator.pop(context, r);
        },
        child: Text(widget.closed ? 'Cancelar venda' : 'Descartar'),
      ),
    ],
  );
}
