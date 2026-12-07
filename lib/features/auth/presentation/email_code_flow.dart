import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_models.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../legal/domain/legal_texts.dart';
import 'auth_widgets.dart';

/// Passos comuns a cadastro e primeiro acesso: código por e-mail + senha, MFA, códigos de
/// recuperação. [requestForm] é o primeiro passo (que pede o código).
class EmailCodeFlow extends ConsumerStatefulWidget {
  const EmailCodeFlow({
    super.key,
    required this.title,
    required this.requestForm,
    this.askName = false,
  });

  final String title;

  /// Monta o formulário inicial; chame `onSent(email)` quando o código for pedido.
  final Widget Function(void Function(String email) onSent) requestForm;

  /// Pergunta o nome (convite: como a equipe vai ver você).
  final bool askName;

  @override
  ConsumerState<EmailCodeFlow> createState() => _EmailCodeFlowState();
}

class _EmailCodeFlowState extends ConsumerState<EmailCodeFlow> {
  String? _email;
  MfaChallenge? _challenge;
  List<String>? _recoveryCodes;
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _name = TextEditingController();
  bool _busy = false;
  bool _acceptedTerms = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    _password.dispose();
    _confirm.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_code.text.trim().length != 6) {
      setState(() => _error = 'Digite o código de 6 dígitos do e-mail.');
      return;
    }
    if (_password.text.length < 12) {
      setState(() => _error = 'A senha precisa ter pelo menos 12 caracteres.');
      return;
    }
    if (_password.text != _confirm.text) {
      setState(() => _error = 'As senhas não conferem.');
      return;
    }
    if (!_acceptedTerms) {
      setState(
        () => _error =
            'Para continuar, aceite os Termos de Uso e a Política de Privacidade.',
      );
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final challenge = await ref
          .read(authRepositoryProvider)
          .verifyEmail(
            email: _email!,
            code: _code.text.trim(),
            password: _password.text,
            termsVersion: kTermsVersion,
            displayName: widget.askName ? _name.text.trim() : null,
          );
      if (!mounted) return;
      _password.clear();
      _confirm.clear();
      setState(() {
        _busy = false;
        _challenge = challenge;
      });
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = problemMessage(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final codes = _recoveryCodes;
    final challenge = _challenge;
    final email = _email;
    return AuthScaffold(
      title: widget.title,
      child: codes != null
          ? RecoveryCodesStep(codes: codes, onContinue: () => context.go('/'))
          : challenge != null
          ? MfaStep(
              challenge: challenge,
              onDone: (c) => c == null
                  ? context.go('/')
                  : setState(() => _recoveryCodes = c),
              onRestart: () => context.go('/login'),
            )
          : email == null
          ? widget.requestForm((sent) => setState(() => _email = sent))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Confira seu e-mail', style: text.titleLarge),
                const SizedBox(height: ConcreteSpacing.sm),
                Text(
                  'Se $email puder usar o Toni\'s CRM, enviamos um código de 6 '
                  'dígitos. Ele vale por 15 minutos.',
                  style: text.bodyMedium,
                ),
                const SizedBox(height: ConcreteSpacing.md),
                AuthError(_error),
                TextField(
                  controller: _code,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Código do e-mail',
                  ),
                ),
                if (widget.askName) ...[
                  const SizedBox(height: ConcreteSpacing.md),
                  TextField(
                    controller: _name,
                    autofillHints: const [AutofillHints.name],
                    decoration: const InputDecoration(
                      labelText: 'Seu nome (se você recebeu um convite)',
                    ),
                  ),
                ],
                const SizedBox(height: ConcreteSpacing.md),
                TextField(
                  controller: _password,
                  obscureText: true,
                  autofillHints: const [AutofillHints.newPassword],
                  decoration: const InputDecoration(
                    labelText: 'Nova senha',
                    helperText:
                        'De 12 a 128 caracteres. Uma frase longa é ótima.',
                  ),
                ),
                const SizedBox(height: ConcreteSpacing.md),
                TextField(
                  controller: _confirm,
                  obscureText: true,
                  autofillHints: const [AutofillHints.newPassword],
                  decoration: const InputDecoration(
                    labelText: 'Repita a senha',
                  ),
                  onSubmitted: (_) => _verify(),
                ),
                const SizedBox(height: ConcreteSpacing.md),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _acceptedTerms,
                  onChanged: _busy
                      ? null
                      : (v) => setState(() => _acceptedTerms = v ?? false),
                  title: const Text(
                    'Li e aceito os Termos de Uso e a Política de Privacidade.',
                  ),
                ),
                Wrap(
                  spacing: ConcreteSpacing.sm,
                  children: [
                    TextButton(
                      onPressed: () => context.push('/termos'),
                      child: const Text('Ler os Termos de Uso'),
                    ),
                    TextButton(
                      onPressed: () => context.push('/privacidade'),
                      child: const Text('Ler a Política de Privacidade'),
                    ),
                  ],
                ),
                const SizedBox(height: ConcreteSpacing.md),
                FilledButton(
                  onPressed: _busy ? null : _verify,
                  child: const Text('Continuar'),
                ),
                TextButton(
                  onPressed: _busy ? null : () => setState(() => _email = null),
                  child: const Text('Não recebi: pedir de novo'),
                ),
              ],
            ),
    );
  }
}
