import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../sales/domain/sales_models.dart';
import '../application/dashboard_providers.dart';
import '../domain/dashboard_models.dart';
import 'dashboard_page.dart';

/// `/painel/metas`: meta de vendas do mês por pessoa. Gerente e admin definem (do mês atual em
/// diante); vendedor vê a própria. O realizado vem do servidor.
class GoalsPage extends ConsumerWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Metas')),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          const MonthBar(),
          ...switch (ref.watch(goalsProvider)) {
            AsyncData(:final value) when !value.enabled => [
              const MessageView(
                title: 'Metas desligadas',
                detail: 'Um admin pode ligar as metas em Configurações.',
              ),
            ],
            AsyncData(:final value) => [
              Text(
                'Meta = valor vendido no mês (itens menos desconto, sem frete e impostos).',
                style: text.bodySmall,
              ),
              for (final g in value.goals)
                Padding(
                  padding: const EdgeInsets.only(top: ConcreteSpacing.sm),
                  child: InkWell(
                    onTap: value.editable ? () => _edit(context, ref, g) : null,
                    child: ConcreteBlock(
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(g.name, style: text.titleSmall),
                                Text(
                                  g.target == null
                                      ? 'Sem meta · vendido ${g.achieved.format()}'
                                      : '${g.achieved.format()} de ${g.target!.format()} (${g.percent ?? 0}%)',
                                  style: text.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          if (value.editable) const Icon(Icons.edit_outlined),
                        ],
                      ),
                    ),
                  ),
                ),
              if (!value.editable && value.goals.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: ConcreteSpacing.md),
                  child: Text(
                    'Metas de meses passados não mudam. Gerente e admin definem as metas.',
                    style: text.bodySmall,
                  ),
                ),
            ],
            AsyncError(:final error) => [
              ErrorView(
                error: error,
                onRetry: () => ref.invalidate(goalsProvider),
              ),
            ],
            _ => [const LoadingView()],
          },
        ],
      ),
    );
  }

  Future<void> _edit(BuildContext context, WidgetRef ref, MemberGoal g) async {
    final done = await showDialog<String>(
      context: context,
      builder: (_) => _GoalDialog(goal: g),
    );
    if (done != null && context.mounted) {
      ref
        ..invalidate(goalsProvider)
        ..invalidate(dashboardProvider);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
    }
  }
}

class _GoalDialog extends ConsumerStatefulWidget {
  const _GoalDialog({required this.goal});

  final MemberGoal goal;

  @override
  ConsumerState<_GoalDialog> createState() => _GoalDialogState();
}

class _GoalDialogState extends ConsumerState<_GoalDialog> {
  late final _value = TextEditingController(
    text: widget.goal.target == null
        ? ''
        : SalesInput.formatCents(widget.goal.target!.cents),
  );
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final month = ref.watch(dashboardMonthProvider);
    return AlertDialog(
      title: Text('Meta de ${widget.goal.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(monthTitle(month)),
          TextField(
            controller: _value,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Valor da meta (R\$)',
              hintText: 'Ex.: 50.000,00',
            ),
          ),
          if (_error != null)
            Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
        ],
      ),
      actions: [
        if (widget.goal.target != null)
          TextButton(
            onPressed: _busy ? null : () => _save(null),
            child: const Text('Tirar meta'),
          ),
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Voltar'),
        ),
        FilledButton(
          onPressed: _busy
              ? null
              : () {
                  final cents = SalesInput.cents(_value.text);
                  if (cents == null || cents <= 0) {
                    setState(() => _error = 'Informe um valor maior que zero.');
                    return;
                  }
                  _save(cents);
                },
          child: const Text('Salvar'),
        ),
      ],
    );
  }

  Future<void> _save(int? cents) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(dashboardRepositoryProvider)
          .setGoal(
            ref.read(dashboardMonthProvider),
            widget.goal.memberId,
            cents,
          );
      if (mounted) {
        Navigator.pop(
          context,
          cents == null ? 'Meta retirada.' : 'Meta salva.',
        );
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
