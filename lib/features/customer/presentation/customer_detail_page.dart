import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../auth/presentation/step_up.dart';
import '../../assistant/presentation/assistant_sheet.dart';
import '../../messaging/application/messaging_providers.dart';
import '../../messaging/presentation/whatsapp_flow.dart';
import '../application/customer_providers.dart';
import '../domain/customer_models.dart';
import '../../../core/document/documents.dart';

/// `/clientes/:id`: dados, contatos e ações (editar, arquivar, responsável, LGPD).
class CustomerDetailPage extends ConsumerWidget {
  const CustomerDetailPage({super.key, required this.customerId});

  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(customerDetailProvider(customerId));
    final viewer = ref.watch(customerViewerProvider).value;
    final customer = detail.value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cliente'),
        actions: [
          if (customer != null && !customer.anonymized)
            IconButton(
              tooltip: 'Editar',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push('/clientes/$customerId/editar'),
            ),
          if (customer != null && viewer != null)
            _Actions(customer: customer, viewer: viewer),
        ],
      ),
      body: switch (detail) {
        AsyncData(value: final c) => _Body(customer: c, viewer: viewer),
        AsyncError(:final error) => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(customerDetailProvider(customerId)),
        ),
        _ => const LoadingView(),
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.customer, required this.viewer});

  final Customer customer;
  final CustomerViewer? viewer;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final c = customer;
    final a = c.address;
    final street = [
      if (a.street != null) a.street!,
      if (a.number != null) a.number!,
      if (a.complement != null) a.complement!,
    ].join(', ');
    final place = [
      if (a.district != null) a.district!,
      if (a.city != null) a.state == null ? a.city! : '${a.city}/${a.state}',
      if (a.postalCode != null)
        'CEP ${a.postalCode!.substring(0, 5)}-${a.postalCode!.substring(5)}',
    ].join(' · ');

    Widget field(String label, String? value) => value == null || value.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: text.labelMedium),
                SelectableText(value, style: text.bodyLarge),
              ],
            ),
          );

    return ListView(
      padding: const EdgeInsets.all(ConcreteSpacing.md),
      children: [
        Text(c.name, style: text.headlineSmall),
        if (c.tradeName != null) Text(c.tradeName!, style: text.titleMedium),
        Text(c.kind.label, style: text.bodySmall),
        if (c.archived || c.anonymized) ...[
          const SizedBox(height: ConcreteSpacing.sm),
          Text(
            c.anonymized
                ? 'Anonimizado: os dados pessoais foram apagados (LGPD).'
                : 'Arquivado: não aparece na lista principal.',
            style: text.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
        const SizedBox(height: ConcreteSpacing.md),
        ConcreteBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              field(
                c.kind.documentLabel,
                c.document == null ? null : Documents.format(c.document!),
              ),
              field('E-mail', c.email),
              field('Telefone', c.phone == null ? null : formatPhone(c.phone!)),
              field('Endereço', street),
              field(street.isEmpty ? 'Endereço' : '', place),
              if (viewer?.seesAllPortfolios ?? false)
                field('Responsável', viewer!.ownerName(c.ownerId)),
              field('Etiquetas', c.tags.join(' · ')),
              field('Observações', c.notes),
            ],
          ),
        ),
        if (!c.anonymized)
          Consumer(
            builder: (context, ref, _) => Wrap(
              spacing: ConcreteSpacing.sm,
              children: [
                if (whatsAppTargets(c).isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => whatsAppToCustomer(context, ref, c),
                    icon: const Icon(Icons.chat_outlined),
                    label: const Text('WhatsApp'),
                  ),
                OutlinedButton.icon(
                  onPressed: () => showAssistant(context, ref, c),
                  icon: const Icon(Icons.auto_awesome_outlined),
                  label: const Text('Assistente'),
                ),
              ],
            ),
          ),
        if (c.contacts.isNotEmpty) ...[
          const SizedBox(height: ConcreteSpacing.md),
          Text('Contatos', style: text.titleMedium),
          const SizedBox(height: ConcreteSpacing.sm),
          for (final p in c.contacts)
            Padding(
              padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
              child: ConcreteBlock(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.role == null ? p.name : '${p.name} · ${p.role}',
                      style: text.titleSmall,
                    ),
                    if (p.email != null) SelectableText(p.email!),
                    if (p.phone != null) SelectableText(formatPhone(p.phone!)),
                  ],
                ),
              ),
            ),
        ],
        _ContactLog(customerId: c.customerId),
      ],
    );
  }
}

/// Contatos registrados por WhatsApp (só quem, quando e o modelo).
class _ContactLog extends ConsumerWidget {
  const _ContactLog({required this.customerId});

  static final _when = DateFormat("dd/MM/yyyy 'às' HH:mm", 'pt_BR');

  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(contactLogProvider(customerId)).value;
    if (items == null || items.isEmpty) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: ConcreteSpacing.md),
        Text('Mensagens por WhatsApp', style: text.titleMedium),
        for (final e in items)
          Padding(
            padding: const EdgeInsets.only(top: ConcreteSpacing.xs),
            child: Text(
              [
                _when.format(e.createdAt.toLocal()),
                ?e.actorName,
                if (e.templateName != null) 'modelo ${e.templateName}',
              ].join(' · '),
              style: text.bodySmall,
            ),
          ),
      ],
    );
  }
}

class _Actions extends ConsumerWidget {
  const _Actions({required this.customer, required this.viewer});

  final Customer customer;
  final CustomerViewer viewer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = customer;
    return PopupMenuButton<String>(
      tooltip: 'Mais ações',
      onSelected: (v) => switch (v) {
        'archive' => _run(
          context,
          ref,
          () => ref
              .read(customerRepositoryProvider)
              .setArchived(c.customerId, archived: !c.archived),
          c.archived ? 'Cliente de volta à lista.' : 'Cliente arquivado.',
        ),
        'owner' => _changeOwner(context, ref),
        'export' => _export(context, ref),
        'anonymize' => _anonymize(context, ref),
        _ => null,
      },
      itemBuilder: (_) => [
        if (!c.anonymized)
          PopupMenuItem(
            value: 'archive',
            child: Text(c.archived ? 'Desarquivar' : 'Arquivar'),
          ),
        if (!c.anonymized && viewer.canReassign)
          const PopupMenuItem(
            value: 'owner',
            child: Text('Trocar responsável'),
          ),
        if (viewer.canHandleLgpd)
          const PopupMenuItem(
            value: 'export',
            child: Text('Exportar dados (LGPD)'),
          ),
        if (viewer.canHandleLgpd && !c.anonymized)
          const PopupMenuItem(
            value: 'anonymize',
            child: Text('Anonimizar (LGPD)'),
          ),
      ],
    );
  }

  Future<void> _run(
    BuildContext context,
    WidgetRef ref,
    Future<Object?> Function() action,
    String done,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await withStepUp(context, ref, action);
      refreshCustomers(ref, customerId: customer.customerId);
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
    }
  }

  Future<void> _changeOwner(BuildContext context, WidgetRef ref) async {
    final owner = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Novo responsável'),
        children: [
          for (final m in viewer.members)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(m.memberId),
              child: Text(
                m.memberId == customer.ownerId
                    ? '${m.displayName} (atual)'
                    : m.displayName,
              ),
            ),
        ],
      ),
    );
    if (owner == null || owner == customer.ownerId || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref
          .read(customerRepositoryProvider)
          .changeOwner(customer.customerId, owner),
      'Responsável alterado.',
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final data = await withStepUp(
        context,
        ref,
        () => ref.read(customerRepositoryProvider).export(customer.customerId),
      );
      if (!context.mounted) return;
      final pretty = const JsonEncoder.withIndent('  ').convert(data);
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Dados do titular'),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(child: SelectableText(pretty)),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: pretty));
                if (context.mounted) Navigator.of(context).pop();
                messenger.showSnackBar(
                  const SnackBar(content: Text('Dados copiados.')),
                );
              },
              child: const Text('Copiar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Fechar'),
            ),
          ],
        ),
      );
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(problemMessage(e))));
    }
  }

  Future<void> _anonymize(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _AnonymizeDialog(),
    );
    if (confirmed != true || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref.read(customerRepositoryProvider).anonymize(customer.customerId),
      'Cliente anonimizado.',
    );
  }
}

class _AnonymizeDialog extends StatefulWidget {
  const _AnonymizeDialog();

  @override
  State<_AnonymizeDialog> createState() => _AnonymizeDialogState();
}

class _AnonymizeDialogState extends State<_AnonymizeDialog> {
  bool _understood = false;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Anonimizar cliente?'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Documento, contatos, endereço, etiquetas e observações serão apagados. '
          'O registro continua nas vendas e comissões como "Cliente anonimizado". '
          'Use para atender a um pedido de eliminação de dados (LGPD).',
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _understood,
          title: const Text('Entendo que não dá para desfazer'),
          onChanged: (v) => setState(() => _understood = v ?? false),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(false),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        onPressed: _understood ? () => Navigator.of(context).pop(true) : null,
        child: const Text('Anonimizar'),
      ),
    ],
  );
}
