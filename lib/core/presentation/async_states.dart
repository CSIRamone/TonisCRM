import 'package:flutter/material.dart';

import '../design_system/design_system.dart';
import '../network/problem_messages.dart';

/// Estados comuns de tela: carregando, erro com nova tentativa e sem sessão.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      label: 'Carregando',
      child: const CircularProgressIndicator(),
    ),
  );
}

class MessageView extends StatelessWidget {
  const MessageView({super.key, required this.title, this.detail, this.action});

  final String title;
  final String? detail;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(ConcreteSpacing.lg),
          child: ConcreteBlock(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleLarge),
                if (detail != null) ...[
                  const SizedBox(height: ConcreteSpacing.sm),
                  Text(detail!, style: text.bodyMedium),
                ],
                if (action != null) ...[
                  const SizedBox(height: ConcreteSpacing.md),
                  action!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => MessageView(
    title: 'Não deu para carregar',
    detail: problemMessage(error),
    action: OutlinedButton(
      onPressed: onRetry,
      child: const Text('Tentar de novo'),
    ),
  );
}

class SignedOutView extends StatelessWidget {
  const SignedOutView({super.key});

  @override
  Widget build(BuildContext context) => const MessageView(
    title: 'Entre na sua conta',
    detail: 'Esta tela mostra dados da sua empresa e precisa de login.',
  );
}
