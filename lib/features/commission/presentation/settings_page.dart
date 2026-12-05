import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../../core/time/business_date.dart';
import '../../team/domain/team_view.dart' show Member;
import '../../auth/presentation/step_up.dart';
import '../application/commission_providers.dart';
import '../domain/commission_models.dart';

/// `/configuracoes`: segmento, base e taxa padrão da comissão, metas e regras por vendedor.
/// Todos leem; só admins alteram (com MFA recente).
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: session == null
          ? const SignedOutView()
          : switch ((
              ref.watch(settingsControllerProvider),
              ref.watch(commissionViewerProvider),
            )) {
              (AsyncData(value: final s), AsyncData(value: final viewer)) =>
                _SettingsContent(
                  // Recria o formulário quando chega uma versão nova do servidor.
                  key: ValueKey(s.version),
                  settings: s,
                  viewer: viewer,
                ),
              (AsyncError(:final error), _) || (_, AsyncError(:final error)) =>
                error is ApiProblem && error.code == 'unauthenticated'
                    ? const SignedOutView()
                    : ErrorView(
                        error: error,
                        onRetry: () {
                          ref.invalidate(settingsControllerProvider);
                          ref.invalidate(commissionViewerProvider);
                        },
                      ),
              _ => const LoadingView(),
            },
    );
  }
}

class _SettingsContent extends ConsumerStatefulWidget {
  const _SettingsContent({
    super.key,
    required this.settings,
    required this.viewer,
  });

  final OrgSettings settings;
  final CommissionViewer viewer;

  @override
  ConsumerState<_SettingsContent> createState() => _SettingsContentState();
}

class _SettingsContentState extends ConsumerState<_SettingsContent> {
  late Segment _segment = widget.settings.segment;
  late CommissionBase _base = widget.settings.commissionBase;
  late bool _goals = widget.settings.goalsEnabled;
  late final _rate = TextEditingController(
    text: Bps.toInput(widget.settings.defaultCommissionBps),
  );
  String? _rateError;
  bool _saving = false;

  @override
  void dispose() {
    _rate.dispose();
    super.dispose();
  }

  bool get _editable => widget.viewer.isAdmin && !_saving;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final s = widget.settings;
    return ListView(
      padding: const EdgeInsets.all(ConcreteSpacing.md),
      children: [
        if (!widget.viewer.isAdmin) ...[
          ConcreteBlock(
            child: Text(
              'Só administradores alteram as configurações.',
              style: text.bodyMedium,
            ),
          ),
          const SizedBox(height: ConcreteSpacing.md),
        ],
        Text('Segmento', style: text.titleLarge),
        const SizedBox(height: ConcreteSpacing.sm),
        RadioGroup<Segment>(
          groupValue: _segment,
          onChanged: (v) {
            if (_editable && v != null) setState(() => _segment = v);
          },
          child: Column(
            children: [
              for (final seg in Segment.values)
                RadioListTile<Segment>(
                  value: seg,
                  enabled: _editable,
                  contentPadding: EdgeInsets.zero,
                  title: Text(seg.label),
                  subtitle: Text(seg.detail),
                ),
            ],
          ),
        ),
        const SizedBox(height: ConcreteSpacing.lg),
        Text('Comissão', style: text.titleLarge),
        const SizedBox(height: ConcreteSpacing.sm),
        RadioGroup<CommissionBase>(
          groupValue: _base,
          onChanged: (v) {
            if (_editable && v != null) setState(() => _base = v);
          },
          child: Column(
            children: [
              for (final b in CommissionBase.values)
                RadioListTile<CommissionBase>(
                  value: b,
                  enabled: _editable,
                  contentPadding: EdgeInsets.zero,
                  title: Text(b.label),
                  subtitle: Text(b.detail),
                ),
            ],
          ),
        ),
        Text('Frete e impostos nunca entram na base.', style: text.bodySmall),
        const SizedBox(height: ConcreteSpacing.md),
        TextField(
          controller: _rate,
          enabled: _editable,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Comissão padrão (%)',
            helperText:
                'Vale quando o vendedor e o cliente não têm regra própria.',
            errorText: _rateError,
            suffixText: '%',
          ),
        ),
        const SizedBox(height: ConcreteSpacing.md),
        SwitchListTile(
          value: _goals,
          contentPadding: EdgeInsets.zero,
          title: const Text('Metas de vendas'),
          subtitle: const Text('Liga o acompanhamento de metas.'),
          onChanged: _editable ? (v) => setState(() => _goals = v) : null,
        ),
        const SizedBox(height: ConcreteSpacing.sm),
        Text(
          s.updatedAt == null
              ? 'Versão ${s.version}'
              : 'Versão ${s.version} · alterada em ${formatBusinessDate(s.updatedAt!)}',
          style: text.bodySmall,
        ),
        Text(
          'Comissões já lançadas guardam a configuração do fechamento e não mudam.',
          style: text.bodySmall,
        ),
        if (widget.viewer.isAdmin) ...[
          const SizedBox(height: ConcreteSpacing.md),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              onPressed: _editable ? _save : null,
              child: const Text('Salvar'),
            ),
          ),
        ],
        if (widget.viewer.seesRules) ...[
          const SizedBox(height: ConcreteSpacing.xl),
          _RulesSection(viewer: widget.viewer),
        ],
      ],
    );
  }

  Future<void> _save() async {
    final bps = Bps.parse(_rate.text);
    if (bps == null) {
      setState(() => _rateError = 'Informe de 0 a 100, ex. 5 ou 2,5.');
      return;
    }
    setState(() {
      _rateError = null;
      _saving = true;
    });
    try {
      await withStepUp(
        context,
        ref,
        () => ref
            .read(settingsControllerProvider.notifier)
            .save(
              segment: _segment,
              commissionBase: _base,
              defaultCommissionBps: bps,
              goalsEnabled: _goals,
            ),
      );
      if (mounted) _snack(context, 'Configurações salvas.');
    } on Object catch (e) {
      if (mounted) _snack(context, problemMessage(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _RulesSection extends ConsumerWidget {
  const _RulesSection({required this.viewer});

  final CommissionViewer viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final rules = ref.watch(commissionRulesControllerProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Regras por vendedor e cliente', style: text.titleLarge),
        Text(
          'Precedência no fechamento: cliente, depois vendedor, depois o padrão.',
          style: text.bodySmall,
        ),
        const SizedBox(height: ConcreteSpacing.sm),
        switch (rules) {
          AsyncData(value: final list) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (list.isEmpty)
                Text('Nenhuma regra: vale o padrão.', style: text.bodyMedium),
              for (final r in list)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    r.scope == RuleScope.seller
                        ? viewer.nameOf(r.targetId)
                        : 'Cliente ${_short(r.targetId)}',
                  ),
                  subtitle: Text(
                    '${Bps.format(r.rateBps)} · desde ${formatBusinessDate(r.since)}',
                  ),
                  trailing: viewer.isAdmin
                      ? IconButton(
                          tooltip: 'Remover regra',
                          icon: const Icon(Icons.close),
                          onPressed: () => _remove(context, ref, r),
                        )
                      : null,
                ),
              if (viewer.isAdmin) ...[
                const SizedBox(height: ConcreteSpacing.sm),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton(
                    onPressed: () => _openSellerRule(context, ref, list),
                    child: const Text('Definir taxa de vendedor'),
                  ),
                ),
              ],
            ],
          ),
          AsyncError(:final error) => Text(
            problemMessage(error),
            style: text.bodyMedium,
          ),
          _ => const LoadingView(),
        },
      ],
    );
  }

  static String _short(String id) => id.length > 8 ? id.substring(0, 8) : id;

  Future<void> _openSellerRule(
    BuildContext context,
    WidgetRef ref,
    List<CommissionRule> rules,
  ) async {
    final result = await showDialog<(String, int)>(
      context: context,
      builder: (_) => _SellerRuleDialog(members: viewer.members, rules: rules),
    );
    if (result == null || !context.mounted) return;
    final (memberId, bps) = result;
    try {
      await withStepUp(
        context,
        ref,
        () => ref
            .read(commissionRulesControllerProvider.notifier)
            .setRule(RuleScope.seller, memberId, bps),
      );
      if (context.mounted) _snack(context, 'Taxa definida.');
    } on Object catch (e) {
      if (context.mounted) _snack(context, problemMessage(e));
    }
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    CommissionRule r,
  ) async {
    try {
      await withStepUp(
        context,
        ref,
        () => ref
            .read(commissionRulesControllerProvider.notifier)
            .removeRule(r.scope, r.targetId),
      );
      if (context.mounted) {
        _snack(context, 'Regra removida. Vale a próxima na precedência.');
      }
    } on Object catch (e) {
      if (context.mounted) _snack(context, problemMessage(e));
    }
  }
}

class _SellerRuleDialog extends StatefulWidget {
  const _SellerRuleDialog({required this.members, required this.rules});

  final List<Member> members;
  final List<CommissionRule> rules;

  @override
  State<_SellerRuleDialog> createState() => _SellerRuleDialogState();
}

class _SellerRuleDialogState extends State<_SellerRuleDialog> {
  String? _memberId;
  final _rate = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _rate.dispose();
    super.dispose();
  }

  void _pick(String? id) {
    final current = widget.rules
        .where((r) => r.scope == RuleScope.seller && r.targetId == id)
        .firstOrNull;
    setState(() {
      _memberId = id;
      if (current != null) _rate.text = Bps.toInput(current.rateBps);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Taxa do vendedor'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _memberId,
            decoration: const InputDecoration(labelText: 'Pessoa'),
            items: [
              for (final m in widget.members)
                DropdownMenuItem(value: m.memberId, child: Text(m.displayName)),
            ],
            onChanged: _pick,
          ),
          const SizedBox(height: ConcreteSpacing.md),
          TextField(
            controller: _rate,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Comissão (%)',
              suffixText: '%',
              errorText: _error,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            final bps = Bps.parse(_rate.text);
            if (_memberId == null || bps == null) {
              setState(
                () => _error = _memberId == null
                    ? 'Escolha a pessoa.'
                    : 'Informe de 0 a 100, ex. 5 ou 2,5.',
              );
              return;
            }
            Navigator.of(context).pop((_memberId!, bps));
          },
          child: const Text('Salvar'),
        ),
      ],
    );
  }
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
