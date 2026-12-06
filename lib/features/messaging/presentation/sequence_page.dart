import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../customer/application/customer_providers.dart';
import '../../customer/data/customer_repository.dart';
import '../../customer/domain/customer_models.dart';
import '../../../core/document/documents.dart';
import '../../../core/network/idempotency_key.dart';
import '../application/messaging_providers.dart';
import '../domain/messaging_models.dart';
import 'whatsapp_flow.dart';

/// `/mensagens/sequencia`: um modelo para vários clientes, um de cada vez. Cada envio é feito
/// pela pessoa no próprio WhatsApp; aqui só abre o próximo e registra o que ela confirmar.
class SequencePage extends ConsumerStatefulWidget {
  const SequencePage({super.key});

  /// Teto de clientes numa sequência.
  static const maxCustomers = 200;

  @override
  ConsumerState<SequencePage> createState() => _SequencePageState();
}

enum _Step { setup, sending, done }

class _SequencePageState extends ConsumerState<SequencePage> {
  _Step _step = _Step.setup;
  String? _tag;
  MessageTemplate? _template;
  bool _loading = false;
  String? _error;

  List<CustomerSummary> _queue = const [];
  int _withoutPhone = 0;
  int _index = 0;
  bool _opened = false;
  bool _recording = false;
  String? _key;
  int _sent = 0;
  int _skipped = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Modo sequência')),
    body: switch (_step) {
      _Step.setup => _setup(context),
      _Step.sending => _sending(context),
      _Step.done => _done(context),
    },
  );

  Widget _setup(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final templates = ref.watch(messageTemplatesProvider);
    final tags = ref.watch(customerTagsProvider).value ?? const <CustomerTag>[];
    return switch (templates) {
      AsyncData(value: final list) when list.isEmpty => const MessageView(
        title: 'Nenhum modelo',
        detail: 'O modo sequência usa um modelo de mensagem.',
      ),
      AsyncData(value: final list) => ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text(
            'Escolha o modelo e quem recebe. O app abre o WhatsApp de um cliente '
            'por vez; você envia de lá e confirma aqui.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ConcreteSpacing.md),
          DropdownButtonFormField<MessageTemplate>(
            initialValue: _template,
            decoration: const InputDecoration(labelText: 'Modelo'),
            items: [
              for (final t in list)
                DropdownMenuItem(value: t, child: Text(t.name)),
            ],
            onChanged: (v) => setState(() => _template = v),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          DropdownButtonFormField<String?>(
            initialValue: _tag,
            decoration: const InputDecoration(labelText: 'Clientes'),
            items: [
              const DropdownMenuItem(
                value: null,
                child: Text('Toda a carteira'),
              ),
              for (final t in tags)
                DropdownMenuItem(
                  value: t.tag,
                  child: Text('Etiqueta: ${t.tag} (${t.count})'),
                ),
            ],
            onChanged: (v) => setState(() => _tag = v),
          ),
          if (_template != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text('Texto', style: text.labelLarge),
            Text(_template!.body),
          ],
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
          ],
          const SizedBox(height: ConcreteSpacing.md),
          FilledButton(
            onPressed: _loading ? null : _start,
            child: Text(_loading ? 'Carregando...' : 'Começar'),
          ),
        ],
      ),
      AsyncError(:final error) => ErrorView(
        error: error,
        onRetry: () => ref.invalidate(messageTemplatesProvider),
      ),
      _ => const LoadingView(),
    };
  }

  Future<void> _start() async {
    if (_template == null) {
      setState(() => _error = 'Escolha o modelo.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final repo = ref.read(customerRepositoryProvider);
      final query = CustomerQuery(tag: _tag);
      final all = <CustomerSummary>[];
      var page = await repo.list(query);
      all.addAll(page.items);
      while (page.hasMore && all.length < SequencePage.maxCustomers) {
        page = await repo.list(query, offset: all.length);
        all.addAll(page.items);
      }
      final capped = all.take(SequencePage.maxCustomers);
      final queue = [
        for (final c in capped)
          if (c.phone != null && whatsAppUri(c.phone!, '') != null) c,
      ];
      if (!mounted) return;
      setState(() {
        _loading = false;
        _queue = queue;
        _withoutPhone = capped.length - queue.length;
        _index = 0;
        _sent = 0;
        _skipped = 0;
        _opened = false;
        _step = queue.isEmpty ? _Step.done : _Step.sending;
      });
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = problemMessage(e);
        });
      }
    }
  }

  String _textFor(CustomerSummary c) {
    final viewer = ref.read(messagingViewerProvider).value;
    return Placeholders.fill(
      _template!.body,
      customer: c.name,
      seller: viewer?.sellerName ?? '',
      company: viewer?.companyName ?? '',
    );
  }

  Widget _sending(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final c = _queue[_index];
    return ListView(
      padding: const EdgeInsets.all(ConcreteSpacing.md),
      children: [
        Text('${_index + 1} de ${_queue.length}', style: text.labelLarge),
        LinearProgressIndicator(value: (_index + 1) / _queue.length),
        const SizedBox(height: ConcreteSpacing.md),
        Text(c.name, style: text.titleLarge),
        Text(formatPhone(c.phone!), style: text.bodySmall),
        const SizedBox(height: ConcreteSpacing.md),
        ConcreteBlock(child: Text(_textFor(c))),
        const SizedBox(height: ConcreteSpacing.md),
        if (!_opened) ...[
          FilledButton.icon(
            onPressed: () => _open(c),
            icon: const Icon(Icons.send),
            label: const Text('Abrir WhatsApp'),
          ),
          TextButton(onPressed: _skip, child: const Text('Pular')),
        ] else ...[
          Text('Você enviou?', style: text.titleMedium),
          FilledButton(
            onPressed: _recording ? null : () => _confirm(c),
            child: Text(_recording ? 'Registrando...' : 'Sim, enviei'),
          ),
          TextButton(
            onPressed: _recording ? null : _skip,
            child: const Text('Não, próximo'),
          ),
        ],
        const SizedBox(height: ConcreteSpacing.md),
        Text('$_sent registrados · $_skipped pulados', style: text.bodySmall),
        TextButton(
          onPressed: () => setState(() => _step = _Step.done),
          child: const Text('Encerrar'),
        ),
      ],
    );
  }

  Future<void> _open(CustomerSummary c) async {
    final ok = await openWhatsApp(ref, c.phone!, _textFor(c));
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não deu para abrir o WhatsApp.')),
      );
      return;
    }
    setState(() => _opened = true);
  }

  Future<void> _confirm(CustomerSummary c) async {
    // A mesma chave se a pessoa tocar de novo depois de um erro: um registro só.
    final key = _key ??= newIdempotencyKey();
    setState(() => _recording = true);
    try {
      await ref
          .read(messagingRepositoryProvider)
          .record(
            customerId: c.customerId,
            templateId: _template!.templateId,
            idempotencyKey: key,
          );
      ref.invalidate(contactLogProvider(c.customerId));
      if (!mounted) return;
      _sent++;
      _next();
    } on Object catch (e) {
      if (mounted) {
        setState(() => _recording = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(problemMessage(e))));
      }
    }
  }

  void _skip() {
    _skipped++;
    _next();
  }

  void _next() => setState(() {
    _opened = false;
    _recording = false;
    _key = null;
    if (_index + 1 >= _queue.length) {
      _step = _Step.done;
    } else {
      _index++;
    }
  });

  Widget _done(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(ConcreteSpacing.md),
      children: [
        Text('Sequência encerrada', style: text.titleLarge),
        const SizedBox(height: ConcreteSpacing.sm),
        Text('$_sent contatos registrados, $_skipped pulados.'),
        if (_queue.isEmpty)
          const Text('Nenhum cliente com telefone para WhatsApp.'),
        if (_withoutPhone > 0)
          Text('$_withoutPhone sem telefone para WhatsApp ficaram de fora.'),
        const SizedBox(height: ConcreteSpacing.md),
        OutlinedButton(
          onPressed: () => setState(() => _step = _Step.setup),
          child: const Text('Nova sequência'),
        ),
      ],
    );
  }
}
