import 'package:flutter/material.dart';

import '../domain/assistant_models.dart';

/// O que vai e o que não vai para a IA. Mesmo texto na configuração e no cliente.
const assistantDataNotice =
    'Vai para a IA: tipo (PF/PJ), cidade/UF, etiquetas, oportunidades, atividades, '
    'pauta e compras recentes. Não vai: nome, CPF/CNPJ, e-mail, telefone, endereço '
    'nem contatos. Textos livres saem mascarados. O registro guarda só quem pediu e '
    'quando, nunca o conteúdo.';

String _destination(AssistantProvider p) => switch (p) {
  AssistantProvider.platform =>
    'Os dados são enviados pelo servidor do Toni\'s à Anthropic (Claude) e usam os '
        'créditos de IA da empresa.',
  AssistantProvider.byok =>
    'Os dados vão deste aparelho direto à Anthropic (Claude), usando a sua chave. '
        'O custo é da sua conta na Anthropic.',
  AssistantProvider.copy =>
    'O pedido é copiado para você colar no app de IA que escolher. Os termos de '
        'privacidade passam a ser os daquele app.',
};

/// Pede o consentimento para um provedor. `true` = aceitou.
Future<bool> askAssistantConsent(
  BuildContext context,
  AssistantProvider provider,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Usar "${provider.label}"?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_destination(provider)),
              const SizedBox(height: 12),
              const Text(assistantDataNotice),
              const SizedBox(height: 12),
              const Text(
                'O assistente só sugere. Nada é agendado ou enviado sem o seu toque. '
                'Você pode retirar o consentimento em Configurações › Assistente.',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Agora não'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Concordo'),
          ),
        ],
      ),
    ) ??
    false;
