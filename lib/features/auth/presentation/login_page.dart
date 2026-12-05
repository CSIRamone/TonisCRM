import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_models.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/router/safe_next.dart';
import 'auth_widgets.dart';

/// `/login`: e-mail e senha, depois o código do app autenticador.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key, this.next});

  final String? next;

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  MfaChallenge? _challenge;
  List<String>? _recoveryCodes;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      setState(() => _error = 'Informe e-mail e senha.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final challenge = await ref
          .read(authRepositoryProvider)
          .login(_email.text.trim(), _password.text);
      if (!mounted) return;
      _password.clear();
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

  void _finish() => context.go(safeNext(widget.next));

  @override
  Widget build(BuildContext context) {
    final codes = _recoveryCodes;
    final challenge = _challenge;
    return AuthScaffold(
      title: 'Entrar',
      child: codes != null
          ? RecoveryCodesStep(codes: codes, onContinue: _finish)
          : challenge != null
          ? MfaStep(
              challenge: challenge,
              onDone: (c) =>
                  c == null ? _finish() : setState(() => _recoveryCodes = c),
              onRestart: () => setState(() => _challenge = null),
            )
          : AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "TONI'S CRM",
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: ConcreteSpacing.lg),
                  AuthError(_error),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    decoration: const InputDecoration(labelText: 'E-mail'),
                  ),
                  const SizedBox(height: ConcreteSpacing.md),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    autofillHints: const [AutofillHints.password],
                    decoration: const InputDecoration(labelText: 'Senha'),
                    onSubmitted: (_) => _login(),
                  ),
                  const SizedBox(height: ConcreteSpacing.lg),
                  FilledButton(
                    onPressed: _busy ? null : _login,
                    child: const Text('Continuar'),
                  ),
                  const SizedBox(height: ConcreteSpacing.md),
                  TextButton(
                    onPressed: () => context.go('/primeiro-acesso'),
                    child: const Text(
                      'Primeiro acesso, convite ou esqueci a senha',
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/cadastro'),
                    child: const Text(
                      'Cadastrar minha empresa (14 dias grátis)',
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
