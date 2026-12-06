import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/billing/billing_surface.dart';
import '../../../core/billing/billing_surface_provider.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../../core/time/business_date.dart';
import '../application/subscription_providers.dart';
import '../domain/plan_offer.dart';
import '../domain/subscription_view.dart';
import '../../billing/presentation/invoices_section.dart';
import 'cancellation_section.dart';
import 'plans_section.dart';

/// `/cobranca`: estado da assinatura. Admin vê tudo; os demais, só se há pendência.
class SubscriptionPage extends ConsumerWidget {
  const SubscriptionPage({super.key, this.now});

  /// Relógio para os textos de prazo (injetável em teste).
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Assinatura')),
      body: session == null
          ? const SignedOutView()
          : switch (ref.watch(subscriptionViewProvider)) {
              AsyncData(value: final view) => RefreshIndicator(
                onRefresh: () => ref.refresh(subscriptionViewProvider.future),
                child: ListView(
                  padding: const EdgeInsets.all(ConcreteSpacing.md),
                  children: switch (view) {
                    AdminSubscriptionView() => _adminContent(
                      context,
                      view,
                      (now ?? DateTime.now)(),
                    ),
                    NeutralSubscriptionView() => [_NeutralBlock(view: view)],
                  },
                ),
              ),
              AsyncError(:final error) => _errorView(ref, error),
              _ => const LoadingView(),
            },
    );
  }

  Widget _errorView(WidgetRef ref, Object error) {
    if (error is ApiProblem && error.code == 'unauthenticated') {
      return const SignedOutView();
    }
    return ErrorView(
      error: error,
      onRetry: () => ref.invalidate(subscriptionViewProvider),
    );
  }

  List<Widget> _adminContent(
    BuildContext context,
    AdminSubscriptionView view,
    DateTime now,
  ) {
    return [
      _AdminStatusBlock(view: view, now: now),
      const SizedBox(height: ConcreteSpacing.md),
      MetricTile(
        label: 'Vagas em uso',
        value: '${view.seats.used}/${view.seats.limit}',
        note: 'Membros ativos e convites pendentes.',
        marked: view.seats.used >= view.seats.limit,
      ),
      const SizedBox(height: ConcreteSpacing.sm),
      Align(
        alignment: Alignment.centerLeft,
        child: OutlinedButton(
          onPressed: () => context.push('/equipe'),
          child: const Text('Gerenciar equipe'),
        ),
      ),
      // Preços e planos não existem na build iOS (Apple 2.5.19): `kBillingUiCompiled`
      // é `const`, então este ramo e o PlansSection somem da build sem a flag.
      if (kBillingUiCompiled) ...[
        const SizedBox(height: ConcreteSpacing.lg),
        PlansSection(view: view, now: now),
        const SizedBox(height: ConcreteSpacing.lg),
        _PortalOnly(
          child: Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton(
              onPressed: () => context.push('/cobranca/dados'),
              child: const Text('Dados de faturamento'),
            ),
          ),
        ),
        const SizedBox(height: ConcreteSpacing.lg),
        const _PortalOnly(child: InvoicesSection()),
        const SizedBox(height: ConcreteSpacing.lg),
        CancellationSection(view: view),
      ],
    ];
  }
}

class _AdminStatusBlock extends StatelessWidget {
  const _AdminStatusBlock({required this.view, required this.now});

  final AdminSubscriptionView view;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final cycle = switch (view.cycle) {
      BillingCycle.monthly => ' · mensal',
      BillingCycle.annual => ' · anual',
      null => '',
    };
    final attention = switch (view.displayStatus) {
      DisplayStatus.expiring ||
      DisplayStatus.grace ||
      DisplayStatus.suspended => true,
      _ => false,
    };
    return ConcreteBlock(
      marked: attention,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusBadge(status: view.displayStatus.badge),
          const SizedBox(height: ConcreteSpacing.md),
          Text('${planLabel(view.planCode)}$cycle', style: text.headlineSmall),
          const SizedBox(height: ConcreteSpacing.sm),
          for (final line in _lines()) ...[
            Text(line, style: text.bodyMedium),
            const SizedBox(height: ConcreteSpacing.xs),
          ],
        ],
      ),
    );
  }

  List<String> _lines() {
    String date(DateTime d) => formatBusinessDate(d);
    String inDays(DateTime d) {
      final days = businessDaysUntil(d, now: now);
      return switch (days) {
        <= 0 => 'hoje',
        1 => 'amanhã',
        _ => 'em $days dias',
      };
    }

    final cutoff = view.cutoffAt;
    final periodEnd = view.currentPeriodEnd;
    return switch (view.displayStatus) {
      DisplayStatus.trialing when view.cancelAtPeriodEnd => [
        if (view.trialEndsAt != null)
          'Cancelamento agendado: o acesso termina em ${date(view.trialEndsAt!)}.',
      ],
      DisplayStatus.trialing => [
        if (view.trialEndsAt != null)
          'O teste termina ${inDays(view.trialEndsAt!)}, em ${date(view.trialEndsAt!)}.',
        if (cutoff != null)
          'Sem pagamento, o acesso fica somente leitura a partir de ${date(cutoff)}.',
      ],
      DisplayStatus.active || DisplayStatus.expiring => [
        if (periodEnd != null)
          view.cancelAtPeriodEnd
              ? 'Cancelamento agendado: o acesso termina em ${date(periodEnd)}.'
              : 'Renova ${inDays(periodEnd)}, em ${date(periodEnd)}.',
      ],
      DisplayStatus.grace => [
        'O pagamento está pendente. O acesso continua completo por enquanto.',
        if (cutoff != null)
          'A partir de ${date(cutoff)}, o app fica somente leitura.',
      ],
      DisplayStatus.suspended => [
        'Assinatura suspensa: o app está em modo somente leitura.',
        if (cutoff != null)
          'Sem pagamento até ${date(cutoff)}, a assinatura é cancelada.',
      ],
      DisplayStatus.canceled => [
        'Assinatura cancelada.',
        if (cutoff != null)
          'Os dados ficam guardados até ${date(cutoff)} e depois são apagados.',
        if (kBillingUiCompiled) 'Para reativar, escolha um plano abaixo.',
      ],
    };
  }
}

class _NeutralBlock extends StatelessWidget {
  const _NeutralBlock({required this.view});

  final NeutralSubscriptionView view;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final cutoff = view.cutoffAt;
    final access = switch (view.accessMode) {
      AccessMode.full => null,
      AccessMode.readOnly =>
        'Por enquanto, o app está em modo somente leitura.',
      AccessMode.none => 'O acesso da empresa está encerrado.',
    };
    if (!view.attentionRequired && access == null) {
      return ConcreteBlock(
        child: Text('Assinatura em dia. Nada a fazer.', style: text.bodyLarge),
      );
    }
    return ConcreteBlock(
      marked: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Há uma pendência na assinatura', style: text.titleLarge),
          const SizedBox(height: ConcreteSpacing.sm),
          Text(
            'Avise um administrador da empresa para regularizar.',
            style: text.bodyMedium,
          ),
          if (access != null) ...[
            const SizedBox(height: ConcreteSpacing.xs),
            Text(access, style: text.bodyMedium),
          ],
          if (cutoff != null && view.accessMode == AccessMode.full) ...[
            const SizedBox(height: ConcreteSpacing.xs),
            Text(
              'O acesso muda em ${formatBusinessDate(cutoff)}.',
              style: text.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}

/// Mostra o filho só no portal web de cobrança (faturas e recibos).
class _PortalOnly extends ConsumerWidget {
  const _PortalOnly({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(billingSurfaceProvider) == BillingSurface.portal
      ? child
      : const SizedBox.shrink();
}
