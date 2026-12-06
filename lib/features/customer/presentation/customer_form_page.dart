import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../application/customer_providers.dart';
import '../domain/customer_models.dart';
import '../../../core/document/documents.dart';

/// `/clientes/:id/editar`: carrega o cliente e abre o formulário.
class CustomerEditPage extends ConsumerWidget {
  const CustomerEditPage({super.key, required this.customerId});

  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(customerDetailProvider(customerId))) {
        AsyncData(value: final c) => CustomerFormPage(initial: c),
        AsyncError(:final error) => Scaffold(
          appBar: AppBar(title: const Text('Editar cliente')),
          body: ErrorView(
            error: error,
            onRetry: () => ref.invalidate(customerDetailProvider(customerId)),
          ),
        ),
        _ => const Scaffold(body: LoadingView()),
      };
}

/// `/clientes/novo` (sem [initial]) e edição. O servidor valida e normaliza de novo.
class CustomerFormPage extends ConsumerStatefulWidget {
  const CustomerFormPage({super.key, this.initial});

  final Customer? initial;

  @override
  ConsumerState<CustomerFormPage> createState() => _CustomerFormPageState();
}

class _ContactFields {
  _ContactFields([CustomerContact? c])
    : name = TextEditingController(text: c?.name),
      role = TextEditingController(text: c?.role),
      email = TextEditingController(text: c?.email),
      phone = TextEditingController(
        text: c?.phone == null ? null : formatPhone(c!.phone!),
      );

  final TextEditingController name;
  final TextEditingController role;
  final TextEditingController email;
  final TextEditingController phone;

  void dispose() {
    name.dispose();
    role.dispose();
    email.dispose();
    phone.dispose();
  }
}

class _CustomerFormPageState extends ConsumerState<CustomerFormPage> {
  late CustomerKind _kind = widget.initial?.kind ?? CustomerKind.company;
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _tradeName = TextEditingController(
    text: widget.initial?.tradeName,
  );
  late final _document = TextEditingController(
    text: widget.initial?.document == null
        ? null
        : Documents.format(widget.initial!.document!),
  );
  late final _email = TextEditingController(text: widget.initial?.email);
  late final _phone = TextEditingController(
    text: widget.initial?.phone == null
        ? null
        : formatPhone(widget.initial!.phone!),
  );
  late final _postalCode = TextEditingController(
    text: widget.initial?.address.postalCode,
  );
  late final _street = TextEditingController(
    text: widget.initial?.address.street,
  );
  late final _number = TextEditingController(
    text: widget.initial?.address.number,
  );
  late final _complement = TextEditingController(
    text: widget.initial?.address.complement,
  );
  late final _district = TextEditingController(
    text: widget.initial?.address.district,
  );
  late final _city = TextEditingController(text: widget.initial?.address.city);
  late final _state = TextEditingController(
    text: widget.initial?.address.state,
  );
  late final _tags = TextEditingController(
    text: widget.initial?.tags.join(', '),
  );
  late final _notes = TextEditingController(text: widget.initial?.notes);
  late final List<_ContactFields> _contacts = [
    for (final c in widget.initial?.contacts ?? const <CustomerContact>[])
      _ContactFields(c),
  ];
  String? _ownerId;

  bool _busy = false;
  String? _error;
  String? _nameError;
  String? _documentError;

  /// Mesma chave enquanto o conteúdo enviado não muda (repetir depois de falha de rede).
  String? _sentPayload;
  String? _idempotencyKey;

  bool get _editing => widget.initial != null;

  @override
  void dispose() {
    for (final c in [
      _name,
      _tradeName,
      _document,
      _email,
      _phone,
      _postalCode,
      _street,
      _number,
      _complement,
      _district,
      _city,
      _state,
      _tags,
      _notes,
    ]) {
      c.dispose();
    }
    for (final c in _contacts) {
      c.dispose();
    }
    super.dispose();
  }

  static String? _opt(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  CustomerDraft _draft() => CustomerDraft(
    kind: _kind,
    name: _name.text.trim(),
    tradeName: _kind == CustomerKind.company ? _opt(_tradeName) : null,
    document: _opt(_document),
    email: _opt(_email),
    phone: _opt(_phone),
    address: CustomerAddress(
      postalCode: _opt(_postalCode),
      street: _opt(_street),
      number: _opt(_number),
      complement: _opt(_complement),
      district: _opt(_district),
      city: _opt(_city),
      state: _opt(_state)?.toUpperCase(),
    ),
    tags: [
      for (final t in _tags.text.split(','))
        if (t.trim().isNotEmpty) t.trim(),
    ],
    notes: _opt(_notes),
    contacts: [
      for (final c in _contacts)
        if (c.name.text.trim().isNotEmpty)
          CustomerContact(
            name: c.name.text.trim(),
            role: _opt(c.role),
            email: _opt(c.email),
            phone: _opt(c.phone),
          ),
    ],
  );

  bool _validate() {
    final name = _name.text.trim();
    final doc = _opt(_document);
    String? docError;
    if (doc != null) {
      final d = Documents.normalize(doc);
      final ok = _kind == CustomerKind.person
          ? Documents.isCpf(d)
          : Documents.isCnpj(d);
      if (!ok) docError = '${_kind.documentLabel} inválido.';
    }
    setState(() {
      _nameError = name.length < 2 ? 'Informe o nome.' : null;
      _documentError = docError;
    });
    return _nameError == null && _documentError == null;
  }

  Future<void> _save() async {
    if (!_validate()) return;
    final draft = _draft();
    final repo = ref.read(customerRepositoryProvider);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final Customer saved;
      if (_editing) {
        saved = await repo.update(
          widget.initial!.customerId,
          draft,
          widget.initial!.version,
        );
      } else {
        final payload = jsonEncode(draft.toJson(ownerId: _ownerId));
        if (payload != _sentPayload) {
          _sentPayload = payload;
          _idempotencyKey = newIdempotencyKey();
        }
        saved = await repo.create(
          draft,
          idempotencyKey: _idempotencyKey!,
          ownerId: _ownerId,
        );
      }
      if (!mounted) return;
      refreshCustomers(ref, customerId: saved.customerId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_editing ? 'Cliente salvo.' : 'Cliente cadastrado.'),
        ),
      );
      if (_editing) {
        context.pop();
      } else {
        context.pushReplacement('/clientes/${saved.customerId}');
      }
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        if (e is ApiProblem &&
            (e.code == 'document-invalid' ||
                e.code == 'document-already-registered')) {
          _documentError = problemMessage(e);
        } else {
          _error = problemMessage(e);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final viewer = ref.watch(customerViewerProvider).value;
    final conflict =
        _error ==
        problemMessage(
          const ApiProblem(status: 409, code: 'version-conflict', title: ''),
        );
    Widget gap() => const SizedBox(height: ConcreteSpacing.md);
    Widget input(
      TextEditingController c,
      String label, {
      TextInputType? keyboard,
      String? error,
      int maxLines = 1,
      List<String>? autofill,
    }) => TextField(
      controller: c,
      enabled: !_busy,
      keyboardType: keyboard,
      maxLines: maxLines,
      autofillHints: autofill,
      decoration: InputDecoration(labelText: label, errorText: error),
    );

    return Scaffold(
      appBar: AppBar(title: Text(_editing ? 'Editar cliente' : 'Novo cliente')),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          if (_error != null) ...[
            ConcreteBlock(
              marked: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_error!),
                  if (conflict)
                    TextButton(
                      onPressed: () {
                        ref.invalidate(
                          customerDetailProvider(widget.initial!.customerId),
                        );
                        context.pop();
                      },
                      child: const Text('Recarregar o cliente'),
                    ),
                ],
              ),
            ),
            gap(),
          ],
          SegmentedButton<CustomerKind>(
            segments: [
              for (final k in CustomerKind.values)
                ButtonSegment(value: k, label: Text(k.label)),
            ],
            selected: {_kind},
            onSelectionChanged: _busy
                ? null
                : (s) => setState(() {
                    _kind = s.first;
                    _documentError = null;
                  }),
          ),
          gap(),
          input(
            _name,
            _kind == CustomerKind.company ? 'Razão social' : 'Nome',
            error: _nameError,
          ),
          if (_kind == CustomerKind.company) ...[
            gap(),
            input(_tradeName, 'Nome fantasia'),
          ],
          gap(),
          input(
            _document,
            _kind.documentLabel,
            error: _documentError,
            keyboard: _kind == CustomerKind.person
                ? TextInputType.number
                : TextInputType.text,
          ),
          gap(),
          input(
            _email,
            'E-mail',
            keyboard: TextInputType.emailAddress,
            autofill: const [AutofillHints.email],
          ),
          gap(),
          input(_phone, 'Telefone / WhatsApp', keyboard: TextInputType.phone),
          if (!_editing && (viewer?.canReassign ?? false)) ...[
            gap(),
            DropdownButtonFormField<String>(
              initialValue: _ownerId ?? viewer!.memberId,
              decoration: const InputDecoration(labelText: 'Responsável'),
              items: [
                for (final m in viewer!.members)
                  DropdownMenuItem(
                    value: m.memberId,
                    child: Text(m.displayName),
                  ),
              ],
              onChanged: _busy ? null : (v) => setState(() => _ownerId = v),
            ),
          ],
          gap(),
          Text('Endereço', style: text.titleMedium),
          gap(),
          input(_postalCode, 'CEP', keyboard: TextInputType.number),
          gap(),
          input(_street, 'Logradouro'),
          gap(),
          Row(
            children: [
              Expanded(child: input(_number, 'Número')),
              const SizedBox(width: ConcreteSpacing.md),
              Expanded(flex: 2, child: input(_complement, 'Complemento')),
            ],
          ),
          gap(),
          input(_district, 'Bairro'),
          gap(),
          Row(
            children: [
              Expanded(flex: 3, child: input(_city, 'Cidade')),
              const SizedBox(width: ConcreteSpacing.md),
              Expanded(child: input(_state, 'UF')),
            ],
          ),
          gap(),
          input(_tags, 'Etiquetas (separadas por vírgula)'),
          gap(),
          input(_notes, 'Observações', maxLines: 4),
          gap(),
          Row(
            children: [
              Expanded(child: Text('Contatos', style: text.titleMedium)),
              TextButton.icon(
                onPressed: _busy || _contacts.length >= 20
                    ? null
                    : () => setState(() => _contacts.add(_ContactFields())),
                icon: const Icon(Icons.add),
                label: const Text('Adicionar contato'),
              ),
            ],
          ),
          for (final (i, c) in _contacts.indexed) ...[
            ConcreteBlock(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: input(c.name, 'Nome do contato')),
                      IconButton(
                        tooltip: 'Remover contato ${i + 1}',
                        icon: const Icon(Icons.close),
                        onPressed: _busy
                            ? null
                            : () {
                                final removed = _contacts.removeAt(i);
                                setState(() {});
                                // Descarta depois do quadro: o campo ainda está na árvore agora.
                                WidgetsBinding.instance.addPostFrameCallback(
                                  (_) => removed.dispose(),
                                );
                              },
                      ),
                    ],
                  ),
                  input(c.role, 'Cargo'),
                  input(
                    c.email,
                    'E-mail',
                    keyboard: TextInputType.emailAddress,
                  ),
                  input(c.phone, 'Telefone', keyboard: TextInputType.phone),
                ],
              ),
            ),
            const SizedBox(height: ConcreteSpacing.sm),
          ],
          gap(),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: Text(_editing ? 'Salvar' : 'Cadastrar'),
          ),
          const SizedBox(height: ConcreteSpacing.xl),
        ],
      ),
    );
  }
}
