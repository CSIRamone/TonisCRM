import 'package:flutter/material.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/idempotency_key.dart';
import '../domain/team_view.dart';

/// Envia o convite; devolve a mensagem de erro, ou `null` se deu certo.
typedef InviteSubmit =
    Future<String?> Function(String email, MemberRole role, String key);

/// Formulário de convite.
///
/// A chave de idempotência é a mesma enquanto e-mail e papel não mudam: repetir depois
/// de uma falha de rede não cria convite duplicado. Mudou o conteúdo, chave nova.
class InviteDialog extends StatefulWidget {
  const InviteDialog({
    super.key,
    required this.roles,
    required this.onSubmit,
    this.newKey = newIdempotencyKey,
  });

  final List<MemberRole> roles;
  final InviteSubmit onSubmit;
  final String Function() newKey;

  @override
  State<InviteDialog> createState() => _InviteDialogState();
}

class _InviteDialogState extends State<InviteDialog> {
  final _email = TextEditingController();
  late MemberRole _role = widget.roles.contains(MemberRole.seller)
      ? MemberRole.seller
      : widget.roles.first;
  String? _error;
  bool _sending = false;
  String? _lastInput;
  String? _key;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  static bool _looksLikeEmail(String v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);

  Future<void> _submit() async {
    final email = _email.text.trim();
    if (!_looksLikeEmail(email)) {
      setState(() => _error = 'Digite um e-mail válido.');
      return;
    }
    final input = '${email.toLowerCase()}|${_role.wire}';
    if (input != _lastInput || _key == null) {
      _lastInput = input;
      _key = widget.newKey();
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    final error = await widget.onSubmit(email, _role, _key!);
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(email);
    } else {
      setState(() {
        _sending = false;
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Convidar para a equipe'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _email,
              autofocus: true,
              enabled: !_sending,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              decoration: const InputDecoration(labelText: 'E-mail'),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: ConcreteSpacing.md),
            Text('Papel', style: Theme.of(context).textTheme.labelLarge),
            RadioGroup<MemberRole>(
              groupValue: _role,
              onChanged: (r) {
                if (!_sending && r != null) setState(() => _role = r);
              },
              child: Column(
                children: [
                  for (final r in widget.roles)
                    RadioListTile<MemberRole>(
                      value: r,
                      title: Text(r.label),
                      contentPadding: EdgeInsets.zero,
                    ),
                ],
              ),
            ),
            if (_error != null)
              Semantics(
                liveRegion: true,
                child: Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _sending ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _sending ? null : _submit,
          child: Text(_sending ? 'Enviando...' : 'Enviar convite'),
        ),
      ],
    );
  }
}
