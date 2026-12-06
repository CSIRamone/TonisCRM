import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../application/messaging_providers.dart';
import '../domain/messaging_models.dart';

/// `/mensagens`: modelos de WhatsApp (gerente e admin mantêm) e o modo sequência.
class TemplatesPage extends ConsumerWidget {
  const TemplatesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final manages =
        ref.watch(messagingViewerProvider).value?.managesTemplates ?? false;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensagens'),
        actions: [
          TextButton(
            onPressed: () => context.push('/mensagens/sequencia'),
            child: const Text('Modo sequência'),
          ),
        ],
      ),
      floatingActionButton: manages
          ? FloatingActionButton.extended(
              onPressed: () => _edit(context, ref, null),
              icon: const Icon(Icons.add),
              label: const Text('Novo modelo'),
            )
          : null,
      body: switch (ref.watch(messageTemplatesProvider)) {
        AsyncData(value: final items) when items.isEmpty => MessageView(
          title: 'Nenhum modelo',
          detail: manages
              ? 'Crie modelos para agilizar as mensagens da equipe.'
              : 'Peça ao gerente para criar modelos de mensagem.',
        ),
        AsyncData(value: final items) => ListView(
          padding: const EdgeInsets.fromLTRB(
            ConcreteSpacing.md,
            ConcreteSpacing.md,
            ConcreteSpacing.md,
            96,
          ),
          children: [
            Text(
              'Marcadores: ${Placeholders.all.join(' ')}',
              style: text.bodySmall,
            ),
            for (final t in items)
              Padding(
                padding: const EdgeInsets.only(top: ConcreteSpacing.sm),
                child: InkWell(
                  onTap: manages ? () => _edit(context, ref, t) : null,
                  child: ConcreteBlock(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name, style: text.titleMedium),
                        Text(t.body),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        AsyncError(:final error) => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(messageTemplatesProvider),
        ),
        _ => const LoadingView(),
      },
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    MessageTemplate? template,
  ) async {
    final done = await showDialog<String>(
      context: context,
      builder: (_) => _TemplateDialog(template: template),
    );
    if (done != null && context.mounted) {
      ref.invalidate(messageTemplatesProvider);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
    }
  }
}

class _TemplateDialog extends ConsumerStatefulWidget {
  const _TemplateDialog({this.template});

  final MessageTemplate? template;

  @override
  ConsumerState<_TemplateDialog> createState() => _TemplateDialogState();
}

class _TemplateDialogState extends ConsumerState<_TemplateDialog> {
  late final _name = TextEditingController(text: widget.template?.name);
  late final _body = TextEditingController(text: widget.template?.body);
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.template != null;
    return AlertDialog(
      title: Text(editing ? 'Editar modelo' : 'Novo modelo'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              maxLength: 80,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
            TextField(
              controller: _body,
              minLines: 3,
              maxLines: 8,
              maxLength: 1000,
              decoration: InputDecoration(
                labelText: 'Texto',
                helperText: 'Use ${Placeholders.all.join(' ')}',
              ),
            ),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: ConcreteColors.danger),
              ),
          ],
        ),
      ),
      actions: [
        if (editing)
          TextButton(
            onPressed: _busy ? null : _archive,
            child: const Text('Arquivar'),
          ),
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Voltar'),
        ),
        FilledButton(
          onPressed: _busy ? null : _save,
          child: const Text('Salvar'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    final body = _body.text.trim();
    if (name.length < 2) {
      setState(() => _error = 'Dê um nome ao modelo (2 a 80 caracteres).');
      return;
    }
    if (body.isEmpty) {
      setState(() => _error = 'Escreva o texto do modelo.');
      return;
    }
    final repo = ref.read(messagingRepositoryProvider);
    final t = widget.template;
    await _run(
      () => t == null
          ? repo.createTemplate(name, body)
          : repo.updateTemplate(t.templateId, name, body, t.version),
      t == null ? 'Modelo criado.' : 'Modelo salvo.',
    );
  }

  Future<void> _archive() => _run(
    () => ref
        .read(messagingRepositoryProvider)
        .archiveTemplate(widget.template!.templateId),
    'Modelo arquivado.',
  );

  Future<void> _run(Future<Object?> Function() action, String done) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      if (mounted) Navigator.pop(context, done);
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
