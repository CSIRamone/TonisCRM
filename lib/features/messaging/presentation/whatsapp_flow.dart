import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/network/problem_messages.dart';
import '../../app_update/application/url_opener.dart';
import '../../customer/domain/customer_models.dart';
import '../../../core/document/documents.dart';
import '../../pipeline/application/pipeline_providers.dart';
import '../application/messaging_providers.dart';
import '../domain/messaging_models.dart';

/// Telefones do cliente que servem para WhatsApp (principal e contatos).
List<WhatsAppTarget> whatsAppTargets(Customer c, {String? opportunityId}) => [
  if (c.phone != null && whatsAppUri(c.phone!, '') != null)
    WhatsAppTarget(
      customerId: c.customerId,
      customerName: c.name,
      phone: c.phone!,
      opportunityId: opportunityId,
    ),
  for (final p in c.contacts)
    if (p.phone != null && whatsAppUri(p.phone!, '') != null)
      WhatsAppTarget(
        customerId: c.customerId,
        customerName: c.name,
        contactName: p.name,
        phone: p.phone!,
        opportunityId: opportunityId,
      ),
];

/// Escolhe o telefone (se houver mais de um) e começa o envio.
Future<void> whatsAppToCustomer(
  BuildContext context,
  WidgetRef ref,
  Customer customer, {
  String? opportunityId,
}) async {
  final targets = whatsAppTargets(customer, opportunityId: opportunityId);
  if (targets.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cliente sem telefone para WhatsApp.')),
    );
    return;
  }
  final target = targets.length == 1
      ? targets.single
      : await showDialog<WhatsAppTarget>(
          context: context,
          builder: (context) => SimpleDialog(
            title: const Text('Mandar para qual número?'),
            children: [
              for (final t in targets)
                SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, t),
                  child: Text(
                    '${t.contactName ?? t.customerName} · ${formatPhone(t.phone)}',
                  ),
                ),
            ],
          ),
        );
  if (target == null || !context.mounted) return;
  await startWhatsApp(context, ref, target);
}

/// Monta a mensagem, abre o WhatsApp de quem envia e pergunta "Você enviou?".
Future<void> startWhatsApp(
  BuildContext context,
  WidgetRef ref,
  WhatsAppTarget target,
) async {
  final composed = await showModalBottomSheet<_Composed>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _Composer(target: target),
  );
  if (composed == null || !context.mounted) return;
  final opened = await openWhatsApp(ref, target.phone, composed.text);
  if (!context.mounted) return;
  if (!opened) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Não deu para abrir o WhatsApp.')),
    );
    return;
  }
  final recorded = await askSent(
    context,
    target: target,
    templateId: composed.templateId,
  );
  if (recorded && context.mounted) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Contato registrado.')));
  }
}

/// Abre o `wa.me`. Falso se o número não servir ou o app não abrir.
Future<bool> openWhatsApp(WidgetRef ref, String phone, String text) async {
  final uri = whatsAppUri(phone, text);
  if (uri == null) return false;
  try {
    return await ref.read(urlOpenerProvider).open(uri);
  } on Object {
    return false;
  }
}

/// "Você enviou?": sim registra (só ids). Verdadeiro se registrou.
Future<bool> askSent(
  BuildContext context, {
  required WhatsAppTarget target,
  String? templateId,
}) async =>
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => SentDialog(target: target, templateId: templateId),
    ) ??
    false;

class SentDialog extends ConsumerStatefulWidget {
  const SentDialog({super.key, required this.target, this.templateId});

  final WhatsAppTarget target;
  final String? templateId;

  @override
  ConsumerState<SentDialog> createState() => _SentDialogState();
}

class _SentDialogState extends ConsumerState<SentDialog> {
  // A mesma chave em "tentar de novo": um toque, um registro.
  final _key = newIdempotencyKey();
  bool _busy = false;
  String? _error;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Você enviou?'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Registra o contato com ${widget.target.customerName}. '
          'O texto e o telefone não são guardados.',
        ),
        if (_error != null) ...[
          const SizedBox(height: ConcreteSpacing.sm),
          Text(_error!, style: const TextStyle(color: ConcreteColors.danger)),
        ],
      ],
    ),
    actions: [
      TextButton(
        onPressed: _busy ? null : () => Navigator.pop(context, false),
        child: const Text('Não'),
      ),
      FilledButton(
        onPressed: _busy ? null : _record,
        child: Text(_busy ? 'Registrando...' : 'Sim, enviei'),
      ),
    ],
  );

  Future<void> _record() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final t = widget.target;
    try {
      await ref
          .read(messagingRepositoryProvider)
          .record(
            customerId: t.customerId,
            opportunityId: t.opportunityId,
            templateId: widget.templateId,
            idempotencyKey: _key,
          );
      ref.invalidate(contactLogProvider(t.customerId));
      if (t.opportunityId != null) {
        ref.invalidate(opportunityDetailProvider(t.opportunityId!));
      }
      if (mounted) Navigator.pop(context, true);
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

final class _Composed {
  const _Composed(this.templateId, this.text);

  final String? templateId;
  final String text;
}

class _Composer extends ConsumerStatefulWidget {
  const _Composer({required this.target});

  final WhatsAppTarget target;

  @override
  ConsumerState<_Composer> createState() => _ComposerState();
}

class _ComposerState extends ConsumerState<_Composer> {
  final _text = TextEditingController();
  String? _templateId;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _apply(MessageTemplate? t, MessagingViewer? viewer) {
    setState(() {
      _templateId = t?.templateId;
      _text.text = t == null
          ? ''
          : Placeholders.fill(
              t.body,
              customer: widget.target.customerName,
              contact: widget.target.contactName,
              seller: viewer?.sellerName ?? '',
              company: viewer?.companyName ?? '',
            );
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final t = widget.target;
    final templates =
        ref.watch(messageTemplatesProvider).value ?? const <MessageTemplate>[];
    final viewer = ref.watch(messagingViewerProvider).value;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ConcreteSpacing.md,
        ConcreteSpacing.md,
        ConcreteSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + ConcreteSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('WhatsApp', style: text.titleLarge),
            Text(
              '${t.contactName ?? t.customerName} · ${formatPhone(t.phone)}',
              style: text.bodySmall,
            ),
            const SizedBox(height: ConcreteSpacing.md),
            if (templates.isNotEmpty)
              Wrap(
                spacing: ConcreteSpacing.sm,
                children: [
                  ChoiceChip(
                    label: const Text('Sem modelo'),
                    selected: _templateId == null,
                    onSelected: (_) => _apply(null, viewer),
                  ),
                  for (final m in templates)
                    ChoiceChip(
                      label: Text(m.name),
                      selected: _templateId == m.templateId,
                      onSelected: (_) => _apply(m, viewer),
                    ),
                ],
              ),
            TextField(
              controller: _text,
              minLines: 3,
              maxLines: 8,
              maxLength: 2000,
              decoration: const InputDecoration(labelText: 'Mensagem'),
            ),
            Text(
              'Abre no seu WhatsApp. Você revisa e envia de lá.',
              style: text.bodySmall,
            ),
            const SizedBox(height: ConcreteSpacing.md),
            FilledButton.icon(
              onPressed: () => Navigator.pop(
                context,
                _Composed(_templateId, _text.text.trim()),
              ),
              icon: const Icon(Icons.send),
              label: const Text('Abrir WhatsApp'),
            ),
          ],
        ),
      ),
    );
  }
}
