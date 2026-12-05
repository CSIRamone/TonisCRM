import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../commission/domain/commission_models.dart' show Segment;
import 'auth_widgets.dart';
import 'email_code_flow.dart';

/// `/cadastro`: empresa nova, 14 dias de teste.
class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) => EmailCodeFlow(
    title: 'Cadastrar empresa',
    requestForm: (onSent) => _SignupForm(onSent: onSent),
  );
}

class _SignupForm extends ConsumerStatefulWidget {
  const _SignupForm({required this.onSent});

  final void Function(String email) onSent;

  @override
  ConsumerState<_SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends ConsumerState<_SignupForm> {
  final _company = TextEditingController();
  final _name = TextEditingController();
  final _email = TextEditingController();
  Segment _segment = Segment.b2b;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _company.dispose();
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_company.text.trim().isEmpty ||
        _name.text.trim().isEmpty ||
        _email.text.trim().isEmpty) {
      setState(() => _error = 'Preencha todos os campos.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(authRepositoryProvider)
          .startSignup(
            companyName: _company.text.trim(),
            segment: _segment.wire,
            displayName: _name.text.trim(),
            email: _email.text.trim(),
          );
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
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '14 dias grátis, com até 5 usuários. Sem cartão.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: ConcreteSpacing.md),
        AuthError(_error),
        TextField(
          controller: _company,
          autofillHints: const [AutofillHints.organizationName],
          decoration: const InputDecoration(labelText: 'Nome da empresa'),
        ),
        const SizedBox(height: ConcreteSpacing.md),
        Text('Para quem vocês vendem?', style: text.titleSmall),
        RadioGroup<Segment>(
          groupValue: _segment,
          onChanged: (v) {
            if (v != null) setState(() => _segment = v);
          },
          child: Column(
            children: [
              for (final s in Segment.values)
                RadioListTile<Segment>(
                  value: s,
                  contentPadding: EdgeInsets.zero,
                  title: Text(s.label),
                  subtitle: Text(s.detail),
                ),
            ],
          ),
        ),
        TextField(
          controller: _name,
          autofillHints: const [AutofillHints.name],
          decoration: const InputDecoration(labelText: 'Seu nome'),
        ),
        const SizedBox(height: ConcreteSpacing.md),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          decoration: const InputDecoration(labelText: 'Seu e-mail'),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: ConcreteSpacing.lg),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: const Text('Receber código'),
        ),
        TextButton(
          onPressed: () => context.go('/login'),
          child: const Text('Já tenho conta'),
        ),
      ],
    );
  }
}
