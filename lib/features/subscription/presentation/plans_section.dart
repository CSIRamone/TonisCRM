import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/billing/billing_surface.dart';
import '../../../core/billing/billing_surface_provider.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_config.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../billing/application/billing_providers.dart';
import '../../billing/domain/billing_models.dart';
import '../application/subscription_providers.dart';
import '../domain/plan_offer.dart';

/// Planos, preços e pagamento. Só usado dentro de `if (kBillingUiCompiled)`.
///
/// Portal web: Pix (cotação no servidor, confirmação e QR). Android (`checkoutLink`):
/// abre o portal no navegador do sistema. Os valores vêm do servidor; o app nunca envia valor.
class PlansSection extends ConsumerStatefulWidget {
  const PlansSection({
    super.key,
    required this.currentPlanCode,
    required this.seatsUsed,
  });

  final String currentPlanCode;
  final int seatsUsed;

  @override
  ConsumerState<PlansSection> createState() => _PlansSectionState();
}

class _PlansSectionState extends ConsumerState<PlansSection> {
  BillingCycle _cycle = BillingCycle.monthly;

  Future<void> _payWithPix(PlanOffer plan) async {
    final checkout = ref.read(pixCheckoutProvider.notifier);
    try {
      final step = await checkout.start(planCode: plan.code, cycle: _cycle);
      if (!mounted) return;
      final Invoice invoice;
      switch (step) {
        case OpenCharge(invoice: final open):
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Já existe um Pix aguardando pagamento.'),
            ),
          );
          invoice = open;
        case ConfirmQuote(:final quote):
          final confirmed = await showDialog<bool>(
            context: context,
            builder: (context) => _ConfirmPixDialog(quote: quote),
          );
          if (confirmed != true || !mounted) return;
          invoice = await checkout.pay(quote);
      }
      if (mounted) await context.push('/cobranca/pix/${invoice.invoiceId}');
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(problemMessage(e))));
      }
    }
  }

  Future<void> _openPortal() async {
    final uri = webPortalBillingUri(kWebPortalUrl);
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o navegador.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Defesa extra além da compilação: a flag do servidor também precisa permitir.
    final surface = ref.watch(billingSurfaceProvider);
    if (surface == BillingSurface.infoOnly) {
      return const SizedBox.shrink();
    }
    final busy = ref.watch(pixCheckoutProvider);
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Planos', style: text.headlineSmall),
        const SizedBox(height: ConcreteSpacing.sm),
        SegmentedButton<BillingCycle>(
          segments: const [
            ButtonSegment(value: BillingCycle.monthly, label: Text('Mensal')),
            ButtonSegment(value: BillingCycle.annual, label: Text('Anual')),
          ],
          selected: {_cycle},
          onSelectionChanged: (s) => setState(() => _cycle = s.first),
        ),
        const SizedBox(height: ConcreteSpacing.md),
        switch (ref.watch(planOffersProvider)) {
          AsyncData(value: final plans) => Column(
            children: [
              for (final plan in plans) ...[
                _PlanTile(
                  plan: plan,
                  cycle: _cycle,
                  current: plan.code == widget.currentPlanCode,
                  seatsUsed: widget.seatsUsed,
                  onPay: surface == BillingSurface.portal && !busy
                      ? () => _payWithPix(plan)
                      : null,
                ),
                const SizedBox(height: ConcreteSpacing.sm),
              ],
            ],
          ),
          AsyncError(:final error) => ErrorView(
            error: error,
            onRetry: () => ref.invalidate(planOffersProvider),
          ),
          _ => const LoadingView(),
        },
        if (surface == BillingSurface.checkoutLink)
          FilledButton.icon(
            onPressed: _openPortal,
            icon: const Icon(Icons.open_in_browser),
            label: const Text('Pagar no navegador'),
          )
        else
          Text(
            'Pagamento por Pix. A assinatura é liberada assim que o Mercado Pago confirma.',
            style: text.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.plan,
    required this.cycle,
    required this.current,
    required this.seatsUsed,
    this.onPay,
  });

  final PlanOffer plan;
  final BillingCycle cycle;
  final bool current;
  final int seatsUsed;

  /// Gera o Pix deste plano (só no portal). `null` esconde/desabilita o botão.
  final VoidCallback? onPay;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final price = plan.priceFor(cycle);
    final savings = cycle == BillingCycle.annual ? plan.annualSavings : null;
    final fits = plan.seatLimit >= seatsUsed;
    return ConcreteBlock(
      marked: current,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  planLabel(plan.code, seatLimit: plan.seatLimit),
                  style: text.titleMedium,
                ),
                if (current) Text('Plano atual', style: text.labelMedium),
                if (!fits)
                  Text(
                    'Não cabe: $seatsUsed vagas em uso.',
                    style: text.bodySmall,
                  ),
                if (savings != null)
                  Text(
                    'Economize ${savings.format()} no ano',
                    style: text.bodySmall,
                  ),
                if (price != null && fits && onPay != null) ...[
                  const SizedBox(height: ConcreteSpacing.sm),
                  OutlinedButton(
                    onPressed: onPay,
                    child: const Text('Pagar com Pix'),
                  ),
                ],
              ],
            ),
          ),
          if (price != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MoneyText(price, style: text.titleMedium),
                Text(
                  cycle == BillingCycle.monthly ? 'por mês' : 'por ano',
                  style: text.bodySmall,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ConfirmPixDialog extends StatelessWidget {
  const _ConfirmPixDialog({required this.quote});

  final Quote quote;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AlertDialog(
      title: const Text('Confirmar pagamento'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${planLabel(quote.planCode)} · '
            '${quote.cycle == BillingCycle.annual ? 'anual' : 'mensal'}',
            style: text.bodyLarge,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          MoneyText(quote.amount, style: text.headlineSmall),
          const SizedBox(height: ConcreteSpacing.sm),
          Text(
            'O Pix vale por 30 minutos. A assinatura é liberada quando o Mercado Pago confirmar o pagamento.',
            style: text.bodySmall,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Gerar Pix'),
        ),
      ],
    );
  }
}
