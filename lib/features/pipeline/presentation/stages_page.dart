import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../application/pipeline_providers.dart';
import '../domain/pipeline_models.dart';

/// `/funil/etapas`: admin renomeia, reordena, cria e remove etapas.
class StagesPage extends ConsumerWidget {
  const StagesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(pipelineStagesProvider)) {
        AsyncData(value: final stages) => _StagesEditor(initial: stages),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Etapas do funil')),
          body: ErrorView(
            error: error,
            onRetry: () => ref.invalidate(pipelineStagesProvider),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

class _Row {
  _Row(this.stageId, String name) : name = TextEditingController(text: name);

  final String? stageId;
  final TextEditingController name;
}

class _StagesEditor extends ConsumerStatefulWidget {
  const _StagesEditor({required this.initial});

  final List<PipelineStage> initial;

  @override
  ConsumerState<_StagesEditor> createState() => _StagesEditorState();
}

class _StagesEditorState extends ConsumerState<_StagesEditor> {
  static const _max = 12;
  late final List<_Row> _rows = [
    for (final s in widget.initial) _Row(s.stageId, s.name),
  ];
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final r in _rows) {
      r.name.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Etapas do funil')),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text(
            'Ganho e perda não são etapas: ficam como situação da oportunidade. '
            'Uma etapa com oportunidades em aberto só sai depois que elas forem movidas.',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.md),
          for (final (i, r) in _rows.indexed)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: ValueKey('stage-$i'),
                    controller: r.name,
                    maxLength: 60,
                    decoration: InputDecoration(labelText: 'Etapa ${i + 1}'),
                  ),
                ),
                IconButton(
                  tooltip: 'Subir',
                  onPressed: i == 0 ? null : () => _swap(i, i - 1),
                  icon: const Icon(Icons.arrow_upward),
                ),
                IconButton(
                  tooltip: 'Descer',
                  onPressed: i == _rows.length - 1
                      ? null
                      : () => _swap(i, i + 1),
                  icon: const Icon(Icons.arrow_downward),
                ),
                IconButton(
                  tooltip: 'Remover etapa ${i + 1}',
                  onPressed: _rows.length == 1
                      ? null
                      : () => setState(() => _rows.removeAt(i).name.dispose()),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          if (_rows.length < _max)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => setState(() => _rows.add(_Row(null, ''))),
                icon: const Icon(Icons.add),
                label: const Text('Adicionar etapa'),
              ),
            ),
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
          ],
          const SizedBox(height: ConcreteSpacing.md),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: Text(_busy ? 'Salvando...' : 'Salvar etapas'),
          ),
        ],
      ),
    );
  }

  void _swap(int a, int b) => setState(() {
    final t = _rows[a];
    _rows[a] = _rows[b];
    _rows[b] = t;
  });

  Future<void> _save() async {
    final names = [for (final r in _rows) r.name.text.trim()];
    if (names.any((n) => n.isEmpty) || names.toSet().length != names.length) {
      setState(() => _error = 'Cada etapa precisa de um nome diferente.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(pipelineRepositoryProvider).replaceStages([
        for (final (i, r) in _rows.indexed)
          (stageId: r.stageId, name: names[i]),
      ]);
      if (!mounted) return;
      ref.invalidate(pipelineStagesProvider);
      refreshPipeline(ref);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Etapas salvas.')));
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
