import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/me.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../auth/presentation/step_up.dart';
import '../application/account_providers.dart';
import '../data/account_repository.dart';

/// `/conta`: meus dados, termos, sair e excluir a conta (exigência das lojas e da LGPD).
class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final text = Theme.of(context).textTheme;
    if (session == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Minha conta')),
        body: const SignedOutView(),
      );
    }
    final me = ref.watch(meProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Minha conta')),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          switch (me) {
            AsyncData(value: final m) => ConcreteBlock(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.displayName, style: text.titleLarge),
                  SelectableText(m.email),
                  Text(
                    '${m.organizationName} · ${m.role.label}',
                    style: text.bodySmall,
                  ),
                ],
              ),
            ),
            AsyncError(:final error) => Text(problemMessage(error)),
            _ => const LinearProgressIndicator(),
          },
          const SizedBox(height: ConcreteSpacing.md),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Termos de Uso'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/termos'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Política de Privacidade'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/privacidade'),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          OutlinedButton(
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
            child: const Text('Sair'),
          ),
          const SizedBox(height: ConcreteSpacing.xl),
          Text('Excluir conta', style: text.titleMedium),
          Text(
            'Apaga seus dados de acesso. Os clientes e vendas que você cadastrou '
            'pertencem à empresa e continuam com ela.',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          OutlinedButton.icon(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => const DeleteAccountDialog(),
            ),
            icon: const Icon(Icons.delete_forever_outlined),
            label: const Text('Excluir minha conta'),
          ),
        ],
      ),
    );
  }
}

/// Mostra o efeito, pede o texto de confirmação e exclui (com MFA recente).
class DeleteAccountDialog extends ConsumerStatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  ConsumerState<DeleteAccountDialog> createState() =>
      _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends ConsumerState<DeleteAccountDialog> {
  final _typed = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _typed.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    try {
      await withStepUp(
        context,
        ref,
        () => ref.read(accountDeletionProvider.notifier).delete(_typed.text),
      );
      if (mounted) Navigator.of(context).pop();
      router.go('/login');
      messenger.showSnackBar(
        const SnackBar(content: Text('Sua conta foi excluída.')),
      );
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
    final preview = ref.watch(deletionPreviewProvider);
    return AlertDialog(
      title: const Text('Excluir minha conta?'),
      content: SingleChildScrollView(
        child: switch (preview) {
          AsyncData(value: final p) => _content(context, p),
          AsyncError(:final error) => Text(problemMessage(error)),
          _ => const LinearProgressIndicator(),
        },
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ListenableBuilder(
          listenable: _typed,
          builder: (context, _) {
            final p = preview.value;
            final matches =
                p != null &&
                _typed.text.trim().toLowerCase() ==
                    p.confirmation.trim().toLowerCase();
            return FilledButton(
              onPressed: _busy || p == null || !matches ? null : _delete,
              child: Text(
                p?.closesOrganization ?? false
                    ? 'Encerrar empresa e excluir'
                    : 'Excluir conta',
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _content(BuildContext context, DeletionPreview p) {
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p.closesOrganization) ...[
          Text(
            'Você é o titular. Excluir a sua conta encerra a empresa:',
            style: text.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: ConcreteSpacing.xs),
          const Text(
            '• a assinatura é cancelada agora, sem reembolso automático;\n'
            '• toda a equipe perde o acesso e os convites são revogados;\n'
            '• os dados da empresa ficam guardados por 60 dias e depois são apagados.',
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          const Text(
            'Para só deixar de usar, prefira cancelar a assinatura em Assinatura.',
          ),
        ] else
          const Text(
            'Você sai da empresa, seus dados de acesso são apagados e não é possível '
            'desfazer. Clientes e vendas continuam com a empresa.',
          ),
        const SizedBox(height: ConcreteSpacing.md),
        Text('Para confirmar, digite: ${p.confirmation}'),
        TextField(
          controller: _typed,
          autocorrect: false,
          enabled: !_busy,
          decoration: InputDecoration(
            labelText: 'Confirmação',
            errorText: _error,
          ),
        ),
      ],
    );
  }
}
