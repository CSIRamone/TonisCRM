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
import '../application/agenda_providers.dart';
import '../domain/agenda_models.dart';

/// `/pauta/:id/editar`: carrega o compromisso e abre o formulário.
class AgendaEditPage extends ConsumerWidget {
  const AgendaEditPage({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(agendaItemProvider(itemId))) {
        AsyncData(value: final item) => AgendaFormPage(initial: item),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Editar compromisso')),
          body: ErrorView(
            error: error,
            onRetry: () => ref.invalidate(agendaItemProvider(itemId)),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

/// Novo compromisso (com repetição opcional) ou edição de um só.
class AgendaFormPage extends ConsumerStatefulWidget {
  const AgendaFormPage({super.key, this.initial, this.day, this.prefill});

  final AgendaItem? initial;

  /// Dia escolhido na pauta (novo compromisso).
  final DateTime? day;
  final AgendaPrefill? prefill;

  @override
  ConsumerState<AgendaFormPage> createState() => _AgendaFormPageState();
}

class _AgendaFormPageState extends ConsumerState<AgendaFormPage> {
  static final _date = DateFormat('dd/MM/yyyy', 'pt_BR');
  static const _durations = [0, 15, 30, 45, 60, 90, 120, 180, 240];
  static const _reminders = <int?>[null, 0, 15, 30, 60, 120, 1440];

  late AgendaKind _kind =
      widget.initial?.kind ?? widget.prefill?.kind ?? AgendaKind.visit;
  late final _title = TextEditingController(
    text: widget.initial?.title ?? widget.prefill?.title,
  );
  late final _notes = TextEditingController(text: widget.initial?.notes);
  late final _occurrences = TextEditingController(text: '4');
  late DateTime _start = _initialStart();
  late int _duration =
      widget.initial?.durationMinutes ??
      (widget.prefill?.kind == AgendaKind.task ? 0 : 30);
  late int? _remind = widget.initial?.remindMinutes ?? 30;
  late String? _customerId =
      widget.initial?.customerId ?? widget.prefill?.customerId;
  late String? _customerName =
      widget.initial?.customerName ?? widget.prefill?.customerName;
  late final String? _opportunityId =
      widget.initial?.opportunityId ?? widget.prefill?.opportunityId;
  Frequency? _frequency;
  bool _busy = false;
  String? _error;
  String? _sentPayload;
  String? _idempotencyKey;

  bool get _editing => widget.initial != null;

  DateTime _initialStart() {
    final initial = widget.initial;
    if (initial != null) return initial.startsAt.toLocal();
    final now = ref.read(agendaNowProvider)();
    final day = widget.day ?? widget.prefill?.day ?? now;
    // Próxima hora cheia (no dia escolhido).
    final sameDay =
        day.year == now.year && day.month == now.month && day.day == now.day;
    final hour = sameDay ? (now.hour + 1).clamp(0, 23) : 9;
    return DateTime(day.year, day.month, day.day, hour);
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _occurrences.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(_editing ? 'Editar compromisso' : 'Novo compromisso'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Wrap(
            spacing: ConcreteSpacing.sm,
            children: [
              for (final k in AgendaKind.values)
                ChoiceChip(
                  label: Text(k.label),
                  selected: _kind == k,
                  onSelected: (_) => setState(() {
                    _kind = k;
                    if (k == AgendaKind.task && !_editing) _duration = 0;
                  }),
                ),
            ],
          ),
          TextField(
            controller: _title,
            maxLength: 200,
            decoration: const InputDecoration(labelText: 'Título'),
          ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy ? null : _pickDate,
                  child: Text(_date.format(_start)),
                ),
              ),
              const SizedBox(width: ConcreteSpacing.sm),
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy ? null : _pickTime,
                  child: Text(DateFormat('HH:mm').format(_start)),
                ),
              ),
            ],
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: _durations.contains(_duration)
                      ? _duration
                      : null,
                  decoration: const InputDecoration(labelText: 'Duração'),
                  items: [
                    for (final d in _durations)
                      DropdownMenuItem(
                        value: d,
                        child: Text(_durationLabel(d)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _duration = v ?? 30),
                ),
              ),
              const SizedBox(width: ConcreteSpacing.md),
              Expanded(
                child: DropdownButtonFormField<int?>(
                  initialValue: _reminders.contains(_remind) ? _remind : null,
                  decoration: const InputDecoration(
                    labelText: 'Lembrete por e-mail',
                  ),
                  items: [
                    for (final r in _reminders)
                      DropdownMenuItem(value: r, child: Text(_remindLabel(r))),
                  ],
                  onChanged: (v) => setState(() => _remind = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Text('Cliente (opcional)', style: text.labelLarge),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy || _opportunityId != null
                      ? null
                      : _pickCustomer,
                  icon: const Icon(Icons.person_search),
                  label: Text(_customerName ?? 'Escolher cliente'),
                ),
              ),
              if (_customerId != null && _opportunityId == null)
                IconButton(
                  tooltip: 'Tirar o cliente',
                  onPressed: () => setState(() {
                    _customerId = null;
                    _customerName = null;
                  }),
                  icon: const Icon(Icons.close),
                ),
            ],
          ),
          if (_opportunityId != null)
            Text(
              'Ligado a uma oportunidade: ao concluir, entra no histórico dela.',
              style: text.bodySmall,
            ),
          if (!_editing) ...[
            const SizedBox(height: ConcreteSpacing.md),
            DropdownButtonFormField<Frequency?>(
              initialValue: _frequency,
              decoration: const InputDecoration(labelText: 'Repetir'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Não repetir')),
                for (final f in Frequency.values)
                  DropdownMenuItem(value: f, child: Text(f.label)),
              ],
              onChanged: (v) => setState(() => _frequency = v),
            ),
            if (_frequency != null)
              TextField(
                controller: _occurrences,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantas vezes (2 a 52)',
                ),
              ),
          ],
          TextField(
            controller: _notes,
            maxLines: 3,
            maxLength: 2000,
            decoration: const InputDecoration(labelText: 'Observações'),
          ),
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

  static String _durationLabel(int m) => switch (m) {
    0 => 'Sem duração',
    < 60 => '$m min',
    _ when m % 60 == 0 => '${m ~/ 60} h',
    _ => '${m ~/ 60} h ${m % 60} min',
  };

  static String _remindLabel(int? m) => switch (m) {
    null => 'Sem lembrete',
    0 => 'Na hora',
    1440 => '1 dia antes',
    < 60 => '$m min antes',
    _ => '${m ~/ 60} h antes',
  };

  Future<void> _pickDate() async {
    final now = ref.read(agendaNowProvider)();
    final picked = await showDatePicker(
      context: context,
      initialDate: _start,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null && mounted) {
      setState(
        () => _start = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _start.hour,
          _start.minute,
        ),
      );
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_start),
    );
    if (picked != null && mounted) {
      setState(
        () => _start = DateTime(
          _start.year,
          _start.month,
          _start.day,
          picked.hour,
          picked.minute,
        ),
      );
    }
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

  Future<void> _save() async {
    final title = _title.text.trim();
    if (title.length < 2) {
      setState(() => _error = 'Informe o título (2 a 200 caracteres).');
      return;
    }
    int? occurrences;
    if (_frequency != null) {
      occurrences = int.tryParse(_occurrences.text.trim());
      if (occurrences == null || occurrences < 2 || occurrences > 52) {
        setState(() => _error = 'Repetir de 2 a 52 vezes.');
        return;
      }
    }
    final notes = _notes.text.trim();
    final draft = AgendaDraft(
      kind: _kind,
      title: title,
      startsAt: _start,
      durationMinutes: _duration,
      notes: notes.isEmpty ? null : notes,
      customerId: _opportunityId == null ? _customerId : null,
      opportunityId: _opportunityId,
      remindMinutes: _remind,
      frequency: _frequency,
      occurrences: occurrences,
    );
    setState(() {
      _busy = true;
      _error = null;
    });
    final repo = ref.read(agendaRepositoryProvider);
    try {
      final String id;
      var message = 'Compromisso salvo.';
      if (_editing) {
        id = (await repo.update(
          widget.initial!.itemId,
          draft,
          widget.initial!.version,
        )).itemId;
      } else {
        final payload = jsonEncode(draft.toJson());
        if (payload != _sentPayload) {
          _sentPayload = payload;
          _idempotencyKey = newIdempotencyKey();
        }
        final (item, count) = await repo.create(
          draft,
          idempotencyKey: _idempotencyKey!,
        );
        id = item.itemId;
        message = count > 1
            ? '$count compromissos agendados.'
            : 'Compromisso agendado.';
      }
      if (!mounted) return;
      refreshAgenda(ref, itemId: id);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      context.pop();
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
