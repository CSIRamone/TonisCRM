import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/money/money.dart';
import '../application/offline_preview.dart';

/// Galeria do design system com um painel de exemplo (dados fictícios).
class GalleryPage extends ConsumerWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = ref.watch(offlinePreviewProvider);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("TONI'S CRM · CONCRETO"),
        actions: [
          TextButton(
            onPressed: () => ref.read(offlinePreviewProvider.notifier).toggle(),
            child: Text(offline ? 'Ficar online' : 'Simular offline'),
          ),
        ],
      ),
      body: Column(
        children: [
          if (offline) const OfflineBanner(pendingChanges: 3),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(ConcreteSpacing.md),
              children: [
                Text('Painel do mês', style: text.headlineLarge),
                const SizedBox(height: ConcreteSpacing.xs),
                Text(
                  'Dados de exemplo. Os números reais chegam com o módulo de vendas.',
                  style: text.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: ConcreteSpacing.lg),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 720 ? 3 : 1;
                    final width =
                        (constraints.maxWidth -
                            ConcreteSpacing.md * (columns - 1)) /
                        columns;
                    return Wrap(
                      spacing: ConcreteSpacing.md,
                      runSpacing: ConcreteSpacing.md,
                      children: [
                        SizedBox(
                          width: width,
                          child: MetricTile(
                            label: 'Vendas fechadas',
                            value: const Money.cents(4825000).format(),
                            note: '23 vendas',
                            marked: true,
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricTile(
                            label: 'Comissão prevista',
                            value: const Money.cents(241250).format(),
                            note: 'Aguardando aprovação',
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: const MetricTile(
                            label: 'Meta',
                            value: '72%',
                            note: 'Faltam 8 dias úteis',
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: ConcreteSpacing.xl),
                Text('Estados da assinatura', style: text.titleLarge),
                const SizedBox(height: ConcreteSpacing.sm),
                Wrap(
                  spacing: ConcreteSpacing.sm,
                  runSpacing: ConcreteSpacing.sm,
                  children: [
                    for (final s in SubscriptionStatus.values)
                      StatusBadge(status: s),
                  ],
                ),
                const SizedBox(height: ConcreteSpacing.xl),
                Text('Ações', style: text.titleLarge),
                const SizedBox(height: ConcreteSpacing.sm),
                Wrap(
                  spacing: ConcreteSpacing.sm,
                  runSpacing: ConcreteSpacing.sm,
                  children: [
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Registrar venda'),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Abrir WhatsApp'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Ver pauta'),
                    ),
                  ],
                ),
                const SizedBox(height: ConcreteSpacing.xl),
                Text('Campo', style: text.titleLarge),
                const SizedBox(height: ConcreteSpacing.sm),
                const TextField(
                  decoration: InputDecoration(labelText: 'Nome do cliente'),
                ),
                const SizedBox(height: ConcreteSpacing.xl),
                Text('Tabela', style: text.titleLarge),
                const SizedBox(height: ConcreteSpacing.sm),
                ConcreteBlock(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final (i, (name, cents)) in const [
                        ('Mercado Boa Vista', 1250000),
                        ('Padaria Central', 98000),
                        ('Auto Peças Sul', 2477000),
                      ].indexed)
                        ColoredBox(
                          color: i.isOdd
                              ? Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHighest
                              : Theme.of(context).colorScheme.surface,
                          child: Padding(
                            padding: const EdgeInsets.all(ConcreteSpacing.md),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(name, style: text.bodyLarge),
                                ),
                                MoneyText(Money.cents(cents)),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: ConcreteSpacing.xl),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
