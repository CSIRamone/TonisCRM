import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';

/// Executa [action]; se o servidor pedir MFA recente (`step-up-required`), pede o código,
/// renova o token e repete uma vez. Cancelar o diálogo relança o erro original.
Future<T> withStepUp<T>(
  BuildContext context,
  WidgetRef ref,
  Future<T> Function() action,
) async {
  try {
    return await action();
  } on ApiProblem catch (e) {
    if (e.code != 'step-up-required' || !context.mounted) rethrow;
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => StepUpDialog(
        onSubmit: (code, recovery) async {
          try {
            await ref
                .read(authControllerProvider.notifier)
                .stepUp(
                  code: recovery ? null : code,
                  recoveryCode: recovery ? code : null,
                );
            return null;
          } on Object catch (err) {
            return problemMessage(err);
          }
        },
      ),
    );
    if (confirmed != true) rethrow;
    return action();
  }
}

/// Pede o código do app autenticador (ou um de recuperação).
class StepUpDialog extends StatefulWidget {
  const StepUpDialog({super.key, required this.onSubmit});

  /// Devolve a mensagem de erro, ou `null` se deu certo.
  final Future<String?> Function(String code, bool recovery) onSubmit;

  @override
  State<StepUpDialog> createState() => _StepUpDialogState();
}

class _StepUpDialogState extends State<StepUpDialog> {
  final _code = TextEditingController();
  bool _recovery = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _code.text.trim();
    if (code.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final error = await widget.onSubmit(code, _recovery);
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _busy = false;
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Confirme sua identidade'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _recovery
              ? 'Digite um dos seus códigos de recuperação.'
              : 'Digite o código de 6 dígitos do seu app autenticador.',
        ),
        TextField(
          controller: _code,
          autofocus: true,
          keyboardType: _recovery ? TextInputType.text : TextInputType.number,
          autofillHints: const [AutofillHints.oneTimeCode],
          decoration: InputDecoration(
            labelText: _recovery ? 'Código de recuperação' : 'Código',
            errorText: _error,
          ),
          onSubmitted: (_) => _submit(),
        ),
        TextButton(
          onPressed: _busy
              ? null
              : () => setState(() {
                  _recovery = !_recovery;
                  _code.clear();
                }),
          child: Text(
            _recovery
                ? 'Usar o app autenticador'
                : 'Usar código de recuperação',
          ),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: _busy ? null : () => Navigator.of(context).pop(false),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: const Text('Confirmar'),
      ),
    ],
  );
}
