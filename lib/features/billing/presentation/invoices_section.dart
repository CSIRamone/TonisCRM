import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/download/save_bytes.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/time/business_date.dart';
import '../../subscription/domain/plan_offer.dart';
import '../application/billing_providers.dart';
import '../domain/billing_models.dart';

/// Faturas e recibos. Só usado dentro de `if (kBillingUiCompiled)` e no portal web.
class InvoicesSection extends ConsumerWidget {
  const InvoicesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Faturas', style: text.headlineSmall),
        const SizedBox(height: ConcreteSpacing.sm),
        switch (ref.watch(invoicesProvider)) {
          AsyncData(value: final list) when list.isEmpty => Text(
            'Nenhuma fatura ainda.',
            style: text.bodyMedium,
          ),
          AsyncData(value: final list) => Column(
            children: [
              for (final invoice in list) ...[
                _InvoiceTile(invoice: invoice),
                const SizedBox(height: ConcreteSpacing.sm),
              ],
            ],
          ),
          AsyncError(:final error) => ErrorView(
            error: error,
            onRetry: () => ref.invalidate(invoicesProvider),
          ),
          _ => const LoadingView(),
        },
      ],
    );
  }
}

class _InvoiceTile extends ConsumerWidget {
  const _InvoiceTile({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final number = invoice.number.toString().padLeft(6, '0');
    return ConcreteBlock(
      marked: invoice.status == InvoiceStatus.awaitingPayment,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nº $number · ${formatBusinessDate(invoice.createdAt)}',
                  style: text.titleSmall,
                ),
                Text(
                  '${planLabel(invoice.planCode)} · '
                  '${invoice.cycle == BillingCycle.annual ? 'anual' : 'mensal'} · '
                  '${invoice.status.label}',
                  style: text.bodySmall,
                ),
              ],
            ),
          ),
          MoneyText(invoice.amount, style: text.titleSmall),
          const SizedBox(width: ConcreteSpacing.sm),
          if (invoice.status == InvoiceStatus.awaitingPayment)
            TextButton(
              onPressed: () =>
                  context.push('/cobranca/pix/${invoice.invoiceId}'),
              child: const Text('Abrir Pix'),
            )
          else if (invoice.status.hasReceipt && canSaveBytes)
            TextButton(
              onPressed: () => _download(context, ref, number),
              child: const Text('Recibo'),
            ),
        ],
      ),
    );
  }

  Future<void> _download(
    BuildContext context,
    WidgetRef ref,
    String number,
  ) async {
    try {
      final bytes = await ref
          .read(billingRepositoryProvider)
          .receipt(invoice.invoiceId);
      saveBytes(
        bytes,
        filename: 'recibo-$number.pdf',
        mimeType: 'application/pdf',
      );
    } on Object catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(problemMessage(e))));
      }
    }
  }
}
