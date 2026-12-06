import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../customer/presentation/customer_picker.dart';
import '../../sales/domain/sales_models.dart';
import '../application/pipeline_providers.dart';
import '../domain/pipeline_models.dart';

/// `/funil/:id/editar`: carrega a oportunidade e abre o formulário.
class OpportunityEditPage extends ConsumerWidget {
  const OpportunityEditPage({super.key, required this.opportunityId});

  final String opportunityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(opportunityDetailProvider(opportunityId))) {
        AsyncData(value: final o) => OpportunityFormPage(initial: o),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Editar oportunidade')),
          body: ErrorView(
            error: error,
            onRetry: () =>
                ref.invalidate(opportunityDetailProvider(opportunityId)),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

/// Nova oportunidade ou edição de título, valor estimado e previsão.
class OpportunityFormPage extends ConsumerStatefulWidget {
  const OpportunityFormPage({super.key, this.initial});

  final Opportunity? initial;

  @override
  ConsumerState<OpportunityFormPage> createState() =>
      _OpportunityFormPageState();
}

class _OpportunityFormPageState extends ConsumerState<OpportunityFormPage> {
  static final _date = DateFormat('dd/MM/yyyy', 'pt_BR');

  late String? _customerId = widget.initial?.customerId;
  late String? _customerName = widget.initial?.customerName;
  late final _title = TextEditingController(text: widget.initial?.title);
  late final _estimate = TextEditingController(
    text: (widget.initial?.estimated.cents ?? 0) == 0
        ? ''
        : SalesInput.formatCents(widget.initial!.estimated.cents),
  );
  late DateTime? _expected = widget.initial?.expectedCloseDate;
  String? _stageId;
  bool _busy = false;
  String? _error;
  String? _sentPayload;
  String? _idempotencyKey;

  bool get _editing => widget.initial != null;

  @override
  void dispose() {
    _title.dispose();
    _estimate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final stages = _editing
        ? const <PipelineStage>[]
        : ref.watch(pipelineStagesProvider).value ?? const <PipelineStage>[];
    return Scaffold(
      appBar: AppBar(
        title: Text(_editing ? 'Editar oportunidade' : 'Nova oportunidade'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text('Cliente', style: text.labelLarge),
          const SizedBox(height: ConcreteSpacing.xs),
          OutlinedButton.icon(
            onPressed: _busy || _editing ? null : _pickCustomer,
            icon: const Icon(Icons.person_search),
            label: Text(_customerName ?? 'Escolher cliente'),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          TextField(
            controller: _title,
            maxLength: 200,
            decoration: const InputDecoration(
              labelText: 'Título',
              hintText: 'Ex.: Renovação do contrato anual',
            ),
          ),
          TextField(
            controller: _estimate,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Valor estimado',
              prefixText: r'R$ ',
              helperText: 'Previsão: não é cobrado nem vira comissão.',
            ),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  _expected == null
                      ? 'Sem previsão de fechamento'
                      : 'Previsão: ${_date.format(_expected!)}',
                ),
              ),
              TextButton(
                onPressed: _busy ? null : _pickDate,
                child: const Text('Escolher data'),
              ),
              if (_expected != null)
                IconButton(
                  tooltip: 'Tirar a previsão',
                  onPressed: () => setState(() => _expected = null),
                  icon: const Icon(Icons.close),
                ),
            ],
          ),
          if (stages.isNotEmpty) ...[
            const SizedBox(height: ConcreteSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _stageId ?? stages.first.stageId,
              decoration: const InputDecoration(labelText: 'Etapa'),
              items: [
                for (final s in stages)
                  DropdownMenuItem(value: s.stageId, child: Text(s.name)),
              ],
              onChanged: (v) => setState(() => _stageId = v),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
          ],
          const SizedBox(height: ConcreteSpacing.md),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: Text(_busy ? 'Salvando...' : 'Salvar'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickCustomer() async {
    final picked = await pickCustomer(context, ref);
    if (picked != null && mounted) {
      setState(() {
        _customerId = picked.customerId;
        _customerName = picked.name;
      });
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expected ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null && mounted) setState(() => _expected = picked);
  }

  Future<void> _save() async {
    final customerId = _customerId;
    if (customerId == null) {
      setState(() => _error = 'Escolha o cliente.');
      return;
    }
    final title = _title.text.trim();
    if (title.length < 2) {
      setState(() => _error = 'Informe o título (2 a 200 caracteres).');
      return;
    }
    final estimate = SalesInput.cents(_estimate.text);
    if (estimate == null) {
      setState(() => _error = 'Valor estimado inválido, ex. 1.500,00.');
      return;
    }
    final draft = OpportunityDraft(
      customerId: customerId,
      title: title,
      estimatedCents: estimate,
      expectedCloseDate: _expected,
      stageId: _editing ? null : _stageId,
    );
    setState(() {
      _busy = true;
      _error = null;
    });
    final repo = ref.read(pipelineRepositoryProvider);
    try {
      final Opportunity saved;
      if (_editing) {
        saved = await repo.update(
          widget.initial!.opportunityId,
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
      refreshPipeline(ref, opportunityId: saved.opportunityId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _editing ? 'Oportunidade salva.' : 'Oportunidade criada.',
          ),
        ),
      );
      if (_editing) {
        context.pop();
      } else {
        context.pushReplacement('/funil/${saved.opportunityId}');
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
