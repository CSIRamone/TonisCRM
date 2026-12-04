import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/billing/billing_surface.dart';
import '../../../core/billing/billing_surface_provider.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/presentation/async_states.dart';
import '../application/subscription_providers.dart';
import '../domain/plan_offer.dart';

/// Planos e preços para o admin comparar. Só usado dentro de `if (kBillingUiCompiled)`.
///
/// Não tem botão de pagar ainda: o checkout (Pix e cartão) chega nas iterações de
/// cobrança. Os valores exibidos vêm do servidor; o app nunca envia valor.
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

  @override
  Widget build(BuildContext context) {
    // Defesa extra além da compilação: a flag do servidor também precisa permitir.
    if (ref.watch(billingSurfaceProvider) == BillingSurface.infoOnly) {
      return const SizedBox.shrink();
    }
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
        Text(
          'O pagamento pelo app chega em breve.',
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
  });

  final PlanOffer plan;
  final BillingCycle cycle;
  final bool current;
  final int seatsUsed;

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
