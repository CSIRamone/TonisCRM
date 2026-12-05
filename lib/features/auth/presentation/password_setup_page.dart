import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import 'auth_widgets.dart';
import 'email_code_flow.dart';

/// `/primeiro-acesso`: convite, primeiro acesso do responsável ou esqueci a senha.
class PasswordSetupPage extends StatelessWidget {
  const PasswordSetupPage({super.key});

  @override
  Widget build(BuildContext context) => EmailCodeFlow(
    title: 'Definir senha',
    askName: true,
    requestForm: (onSent) => _EmailForm(onSent: onSent),
  );
}

class _EmailForm extends ConsumerStatefulWidget {
  const _EmailForm({required this.onSent});

  final void Function(String email) onSent;

  @override
  ConsumerState<_EmailForm> createState() => _EmailFormState();
}

class _EmailFormState extends ConsumerState<_EmailForm> {
  final _email = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_email.text.trim().isEmpty) {
      setState(() => _error = 'Informe seu e-mail.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(authRepositoryProvider)
          .startPasswordSetup(_email.text.trim());
      if (mounted) widget.onSent(_email.text.trim());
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
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        'Recebeu um convite, é seu primeiro acesso ou esqueceu a senha? '
        'Informe seu e-mail e enviaremos um código.',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      const SizedBox(height: ConcreteSpacing.md),
      AuthError(_error),
      TextField(
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        decoration: const InputDecoration(labelText: 'E-mail'),
        onSubmitted: (_) => _submit(),
      ),
      const SizedBox(height: ConcreteSpacing.lg),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: const Text('Receber código'),
      ),
      TextButton(
        onPressed: () => context.go('/login'),
        child: const Text('Voltar para o login'),
      ),
    ],
  );
}
