import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/billing/billing_surface.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/document/documents.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../auth/presentation/step_up.dart';
import '../application/billing_providers.dart';
import '../domain/billing_models.dart';

/// `/cobranca/dados`: razão social, CPF/CNPJ, e-mail e endereço que saem no recibo.
/// Fora da build com UI de cobrança (iOS), a rota não mostra nada.
class BillingProfilePage extends ConsumerWidget {
  const BillingProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dados de faturamento')),
      body: !kBillingUiCompiled
          ? const MessageView(title: 'Indisponível nesta versão do app.')
          : ref.watch(sessionControllerProvider) == null
          ? const SignedOutView()
          : switch (ref.watch(billingProfileProvider)) {
              AsyncData(value: final profile) => BillingProfileForm(
                key: ValueKey(profile.version),
                profile: profile,
              ),
              AsyncError(:final error) => ErrorView(
                error: error,
                onRetry: () => ref.invalidate(billingProfileProvider),
              ),
              _ => const LoadingView(),
            },
    );
  }
}

/// Formulário. Avisa cedo CPF/CNPJ inválido; quem valida de fato é o servidor.
class BillingProfileForm extends ConsumerStatefulWidget {
  const BillingProfileForm({super.key, required this.profile});

  final BillingProfile profile;

  @override
  ConsumerState<BillingProfileForm> createState() => _BillingProfileFormState();
}

class _BillingProfileFormState extends ConsumerState<BillingProfileForm> {
  late final _name = TextEditingController(text: widget.profile.legalName);
  late final _document = TextEditingController(
    text: widget.profile.document == null
        ? null
        : Documents.format(widget.profile.document!),
  );
  late final _email = TextEditingController(text: widget.profile.email);
  late final _postal = TextEditingController(text: widget.profile.postalCode);
  late final _street = TextEditingController(text: widget.profile.street);
  late final _number = TextEditingController(text: widget.profile.streetNumber);
  late final _complement = TextEditingController(
    text: widget.profile.complement,
  );
  late final _district = TextEditingController(text: widget.profile.district);
  late final _city = TextEditingController(text: widget.profile.city);
  late final _state = TextEditingController(text: widget.profile.state);

  String? _nameError;
  String? _documentError;
  String? _error;

  @override
  void dispose() {
    for (final c in [
      _name,
      _document,
      _email,
      _postal,
      _street,
      _number,
      _complement,
      _district,
      _city,
      _state,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool _validate() {
    final doc = Documents.normalize(_document.text);
    setState(() {
      _nameError = _name.text.trim().length < 2
          ? 'Informe o nome ou a razão social.'
          : null;
      _documentError = Documents.isCpf(doc) || Documents.isCnpj(doc)
          ? null
          : 'CPF ou CNPJ inválido.';
      _error = null;
    });
    return _nameError == null && _documentError == null;
  }

  Future<void> _save() async {
    if (!_validate()) return;
    final input = BillingProfileInput(
      legalName: _name.text,
      document: _document.text,
      version: widget.profile.version,
      email: _email.text,
      postalCode: _postal.text,
      street: _street.text,
      streetNumber: _number.text,
      complement: _complement.text,
      district: _district.text,
      city: _city.text,
      state: _state.text,
    );
    final messenger = ScaffoldMessenger.of(context);
    try {
      await withStepUp(
        context,
        ref,
        () => ref.read(billingProfileSaverProvider.notifier).save(input),
      );
      messenger.showSnackBar(
        const SnackBar(content: Text('Dados de faturamento salvos.')),
      );
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _error = problemMessage(e);
        if (e is ApiProblem && e.code == 'document-invalid') {
          _documentError = 'CPF ou CNPJ inválido.';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(billingProfileSaverProvider);
    final text = Theme.of(context).textTheme;
    Widget field(
      TextEditingController c,
      String label, {
      String? error,
      TextInputType? keyboard,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
      child: TextField(
        controller: c,
        enabled: !busy,
        keyboardType: keyboard,
        decoration: InputDecoration(labelText: label, errorText: error),
      ),
    );

    return ListView(
      padding: const EdgeInsets.all(ConcreteSpacing.md),
      children: [
        Text(
          'Estes dados saem no recibo de pagamento. Não substituem a nota fiscal.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: ConcreteSpacing.md),
        if (_error != null) ...[
          ConcreteBlock(marked: true, child: Text(_error!)),
          const SizedBox(height: ConcreteSpacing.md),
        ],
        field(_name, 'Nome ou razão social', error: _nameError),
        field(
          _document,
          'CPF ou CNPJ',
          error: _documentError,
          keyboard: TextInputType.text,
        ),
        field(
          _email,
          'E-mail para cobrança (opcional)',
          keyboard: TextInputType.emailAddress,
        ),
        const SizedBox(height: ConcreteSpacing.sm),
        Text('Endereço (opcional)', style: text.titleSmall),
        const SizedBox(height: ConcreteSpacing.sm),
        field(_postal, 'CEP', keyboard: TextInputType.number),
        field(_street, 'Logradouro'),
        field(_number, 'Número'),
        field(_complement, 'Complemento'),
        field(_district, 'Bairro'),
        field(_city, 'Cidade'),
        field(_state, 'UF'),
        const SizedBox(height: ConcreteSpacing.md),
        FilledButton(
          onPressed: busy ? null : _save,
          child: const Text('Salvar'),
        ),
      ],
    );
  }
}
