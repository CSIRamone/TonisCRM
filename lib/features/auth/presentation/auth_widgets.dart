import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_models.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../app_update/application/url_opener.dart';

/// Moldura das telas de login: coluna central estreita, rolável.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(ConcreteSpacing.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: child,
          ),
        ),
      ),
    ),
  );
}

/// Mensagem de erro em bloco marcado (forma + texto, não só cor).
class AuthError extends StatelessWidget {
  const AuthError(this.message, {super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: ConcreteSpacing.md),
      child: ConcreteBlock(
        marked: true,
        child: Semantics(
          liveRegion: true,
          child: Text(message!, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ),
    );
  }
}

/// Passo de MFA: cadastra o TOTP (primeira vez) ou confere o código.
class MfaStep extends ConsumerStatefulWidget {
  const MfaStep({
    super.key,
    required this.challenge,
    required this.onDone,
    required this.onRestart,
  });

  final MfaChallenge challenge;

  /// Sessão aberta. Recebe os códigos de recuperação quando o TOTP acabou de ser cadastrado.
  final void Function(List<String>? recoveryCodes) onDone;

  /// O desafio venceu: volta ao começo (senha ou código por e-mail).
  final VoidCallback onRestart;

  @override
  ConsumerState<MfaStep> createState() => _MfaStepState();
}

class _MfaStepState extends ConsumerState<MfaStep> {
  final _code = TextEditingController();
  bool _recovery = false;
  bool _busy = false;
  String? _error;
  bool _expired = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _code.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Digite o código.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final codes = await ref
          .read(authControllerProvider.notifier)
          .completeMfa(
            widget.challenge.challengeToken,
            code: _recovery ? null : code,
            recoveryCode: _recovery ? code : null,
          );
      if (mounted) widget.onDone(codes);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = problemMessage(e);
        _expired = e is ApiProblem && e.code == 'challenge-expired';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final enrollment = widget.challenge.enrollment;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.challenge.enroll && enrollment != null) ...[
          Text('Ative a verificação em duas etapas', style: text.titleLarge),
          const SizedBox(height: ConcreteSpacing.sm),
          Text(
            'É obrigatória. Use um app autenticador gratuito, como Google '
            'Authenticator, Microsoft Authenticator, 2FAS ou Aegis.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Text('1. No app, leia o QR code:', style: text.titleSmall),
          const SizedBox(height: ConcreteSpacing.sm),
          Center(
            child: Semantics(
              label: 'QR code para o app autenticador',
              child: Image.memory(
                base64Decode(enrollment.qrPngBase64),
                width: 200,
                height: 200,
                filterQuality: FilterQuality.none,
                gaplessPlayback: true,
              ),
            ),
          ),
          if (!kIsWeb)
            TextButton(
              onPressed: () => ref
                  .read(urlOpenerProvider)
                  .open(Uri.parse(enrollment.otpauthUri)),
              child: const Text('Abrir no app autenticador deste aparelho'),
            ),
          const SizedBox(height: ConcreteSpacing.sm),
          Text('Ou digite esta chave:', style: text.bodySmall),
          SelectableText(
            enrollment.groupedSecret,
            style: ConcreteTypography.numeric(text.titleMedium!),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Text(
            '2. Digite o código de 6 dígitos que aparece:',
            style: text.titleSmall,
          ),
        ] else ...[
          Text('Verificação em duas etapas', style: text.titleLarge),
          const SizedBox(height: ConcreteSpacing.sm),
          Text(
            _recovery
                ? 'Digite um dos seus códigos de recuperação.'
                : 'Digite o código de 6 dígitos do seu app autenticador.',
            style: text.bodyMedium,
          ),
        ],
        const SizedBox(height: ConcreteSpacing.sm),
        AuthError(_error),
        TextField(
          controller: _code,
          autofocus: true,
          enabled: !_expired,
          keyboardType: _recovery ? TextInputType.text : TextInputType.number,
          autofillHints: const [AutofillHints.oneTimeCode],
          inputFormatters: _recovery
              ? null
              : [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
          decoration: InputDecoration(
            labelText: _recovery ? 'Código de recuperação' : 'Código',
          ),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: ConcreteSpacing.md),
        if (_expired)
          FilledButton(
            onPressed: widget.onRestart,
            child: const Text('Recomeçar'),
          )
        else
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Text(widget.challenge.enroll ? 'Ativar e entrar' : 'Entrar'),
          ),
        if (!widget.challenge.enroll)
          TextButton(
            onPressed: _busy
                ? null
                : () => setState(() {
                    _recovery = !_recovery;
                    _code.clear();
                    _error = null;
                  }),
            child: Text(
              _recovery
                  ? 'Usar o app autenticador'
                  : 'Perdi o acesso ao app: usar código de recuperação',
            ),
          ),
      ],
    );
  }
}

/// Códigos de recuperação: mostrados uma única vez, logo depois de cadastrar o TOTP.
class RecoveryCodesStep extends StatefulWidget {
  const RecoveryCodesStep({
    super.key,
    required this.codes,
    required this.onContinue,
  });

  final List<String> codes;
  final VoidCallback onContinue;

  @override
  State<RecoveryCodesStep> createState() => _RecoveryCodesStepState();
}

class _RecoveryCodesStepState extends State<RecoveryCodesStep> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Guarde seus códigos de recuperação', style: text.titleLarge),
        const SizedBox(height: ConcreteSpacing.sm),
        Text(
          'Se perder o celular, cada código entra uma vez no lugar do app '
          'autenticador. Eles não serão mostrados de novo.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: ConcreteSpacing.md),
        ConcreteBlock(
          child: SelectableText(
            widget.codes.join('\n'),
            style: ConcreteTypography.numeric(text.titleMedium!),
          ),
        ),
        const SizedBox(height: ConcreteSpacing.sm),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton(
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: widget.codes.join('\n')),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Códigos copiados.')),
                );
              }
            },
            child: const Text('Copiar códigos'),
          ),
        ),
        CheckboxListTile(
          value: _saved,
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('Guardei os códigos em lugar seguro'),
          onChanged: (v) => setState(() => _saved = v ?? false),
        ),
        FilledButton(
          onPressed: _saved ? widget.onContinue : null,
          child: const Text('Continuar'),
        ),
      ],
    );
  }
}
