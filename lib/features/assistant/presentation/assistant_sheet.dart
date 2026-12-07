import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../agenda/application/agenda_providers.dart';
import '../../agenda/domain/agenda_models.dart';
import '../../app_update/application/url_opener.dart';
import '../../customer/domain/customer_models.dart';
import '../../messaging/presentation/whatsapp_flow.dart';
import '../application/assistant_providers.dart';
import '../application/assistant_runner.dart';
import '../data/anthropic_direct_client.dart';
import '../domain/assistant_models.dart';
import 'consent_dialog.dart';

/// Apps de IA para colar o pedido ("copiar e abrir outro app").
const assistantCopyTargets = <(String, String)>[
  ('Claude', 'https://claude.ai/new'),
  ('ChatGPT', 'https://chatgpt.com/'),
  ('Gemini', 'https://gemini.google.com/app'),
];

const creditsExhaustedMessage =
    'Os créditos de IA acabaram neste mês. O app continua funcionando: use outra '
    'opção do assistente ou aguarde o próximo mês.';

/// Abre o assistente para um cliente (resumo e próxima ação).
Future<void> showAssistant(
  BuildContext context,
  WidgetRef ref,
  Customer customer,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => AssistantSheet(customer: customer),
);

class AssistantSheet extends ConsumerStatefulWidget {
  const AssistantSheet({super.key, required this.customer});

  final Customer customer;

  @override
  ConsumerState<AssistantSheet> createState() => _AssistantSheetState();
}

class _AssistantSheetState extends ConsumerState<AssistantSheet> {
  bool _busy = false;
  String? _error;
  AssistantOutcome? _outcome;

  Future<void> _run(AssistantSettings s, AssistantProvider p) async {
    if (!s.consented(p)) {
      if (!await askAssistantConsent(context, p)) return;
      try {
        await ref.read(assistantRepositoryProvider).setConsent(p, true);
      } on Object catch (e) {
        if (mounted) setState(() => _error = problemMessage(e));
        return;
      }
    }
    setState(() {
      _busy = true;
      _error = null;
      _outcome = null;
    });
    try {
      final outcome = await ref
          .read(assistantRunnerProvider)
          .run(widget.customer.customerId, p);
      if (outcome is CopyOutcome) {
        await Clipboard.setData(ClipboardData(text: outcome.text));
      }
      if (mounted) setState(() => _outcome = outcome);
    } on Object catch (e) {
      if (mounted) setState(() => _error = _message(e));
    } finally {
      ref.invalidate(assistantSettingsProvider);
      if (mounted) setState(() => _busy = false);
    }
  }

  static String _message(Object e) => switch (e) {
    ApiProblem(code: 'ai-credits-exhausted') => creditsExhaustedMessage,
    ByokFailure(:final kind) => kind.message,
    ByokKeyMissing() =>
      'Salve a sua chave da Anthropic em Configurações › Assistente.',
    _ => problemMessage(e),
  };

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final settings = ref.watch(assistantSettingsProvider);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      maxChildSize: 0.95,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text('Assistente', style: text.titleLarge),
          Text(
            'Resumo do cliente e sugestão de próxima ação.',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.md),
          switch (settings) {
            AsyncData(value: final s) => _providers(context, s),
            AsyncError(:final error) => Text(problemMessage(error)),
            _ => const LinearProgressIndicator(),
          },
          if (_busy) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Semantics(
              label: 'Gerando sugestão',
              child: const LinearProgressIndicator(),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            ConcreteBlock(
              child: Text(
                _error!,
                style: text.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ],
          if (_outcome case SuggestionOutcome(:final suggestion))
            _SuggestionView(customer: widget.customer, suggestion: suggestion),
          if (_outcome is CopyOutcome) const _CopyView(),
        ],
      ),
    );
  }

  Widget _providers(BuildContext context, AssistantSettings s) {
    final text = Theme.of(context).textTheme;
    if (!s.policy.enabled) {
      return Text(
        s.canEdit
            ? 'O assistente está desligado na empresa. Ligue em Configurações › Assistente.'
            : 'O assistente está desligado na empresa. Fale com um administrador.',
      );
    }
    final allowed = [
      for (final p in AssistantProvider.values)
        if (s.policy.allows(p)) p,
    ];
    if (allowed.isEmpty) {
      return const Text('Nenhuma opção de IA está liberada na empresa.');
    }
    final byokKey = ref.watch(byokKeyProvider).value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final p in allowed)
          Padding(
            padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
            child: OutlinedButton(
              onPressed: _busy || !_usable(s, p, byokKey)
                  ? null
                  : () => _run(s, p),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: ConcreteSpacing.sm,
                ),
                child: Column(
                  children: [
                    Text(p.label, style: text.titleSmall),
                    Text(_hint(s, p, byokKey), style: text.bodySmall),
                  ],
                ),
              ),
            ),
          ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            context.push('/configuracoes/ia');
          },
          child: const Text('Configurações do assistente'),
        ),
      ],
    );
  }

  static bool _usable(AssistantSettings s, AssistantProvider p, String? key) =>
      switch (p) {
        AssistantProvider.platform => s.platformAvailable && !s.usage.exhausted,
        AssistantProvider.byok => key != null,
        AssistantProvider.copy => true,
      };

  static String _hint(AssistantSettings s, AssistantProvider p, String? key) =>
      switch (p) {
        AssistantProvider.platform when !s.platformAvailable =>
          'Indisponível no momento.',
        AssistantProvider.platform when s.usage.exhausted =>
          'Os créditos de IA acabaram neste mês.',
        AssistantProvider.platform =>
          '${s.usage.remaining} de ${s.usage.limit} créditos neste mês',
        AssistantProvider.byok when key == null =>
          'Salve a sua chave nas configurações.',
        AssistantProvider.byok => 'Custo na sua conta da Anthropic',
        AssistantProvider.copy => 'Copia o pedido para colar em outro app',
      };
}

class _SuggestionView extends ConsumerWidget {
  const _SuggestionView({required this.customer, required this.suggestion});

  final Customer customer;
  final AssistantSuggestion suggestion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final usage = suggestion.usage;
    return Padding(
      padding: const EdgeInsets.only(top: ConcreteSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConcreteBlock(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Resumo', style: text.titleMedium),
                // Só texto: a saída da IA não vira link nem imagem.
                SelectableText(suggestion.summary, style: text.bodyLarge),
                const SizedBox(height: ConcreteSpacing.xs),
                Text(
                  'Gerado por IA. Confira antes de agir.'
                  '${usage == null ? '' : ' Créditos: ${usage.used} de ${usage.limit}.'}',
                  style: text.bodySmall,
                ),
              ],
            ),
          ),
          if (suggestion.nextActions.isNotEmpty) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text('Próximas ações sugeridas', style: text.titleMedium),
            const SizedBox(height: ConcreteSpacing.sm),
            for (final a in suggestion.nextActions)
              Padding(
                padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
                child: ConcreteBlock(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${a.kind.label} · ${_when(a.inDays)}',
                        style: text.labelMedium,
                      ),
                      Text(a.title, style: text.titleSmall),
                      if (a.reason.isNotEmpty)
                        Text(a.reason, style: text.bodySmall),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => _act(context, ref, a),
                          child: Text(
                            a.kind == AssistantActionKind.whatsapp
                                ? 'Abrir WhatsApp'
                                : 'Agendar',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  static String _when(int days) => switch (days) {
    0 => 'hoje',
    1 => 'amanhã',
    _ => 'em $days dias',
  };

  /// Só abre o formulário ou o WhatsApp já preenchidos: quem confirma é a pessoa.
  void _act(BuildContext context, WidgetRef ref, AssistantAction a) {
    if (a.kind == AssistantActionKind.whatsapp) {
      whatsAppToCustomer(context, ref, customer);
      return;
    }
    final now = ref.read(agendaNowProvider)();
    final day = DateTime(now.year, now.month, now.day + a.inDays);
    final kind = switch (a.kind) {
      AssistantActionKind.call => AgendaKind.call,
      AssistantActionKind.visit => AgendaKind.visit,
      AssistantActionKind.meeting => AgendaKind.meeting,
      _ => AgendaKind.task,
    };
    Navigator.pop(context);
    context.push(
      '/pauta/nova',
      extra: AgendaPrefill(
        customerId: customer.customerId,
        customerName: customer.name,
        title: a.title,
        kind: kind,
        day: day,
      ),
    );
  }
}

class _CopyView extends ConsumerWidget {
  const _CopyView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: ConcreteSpacing.md),
      child: ConcreteBlock(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pedido copiado', style: text.titleMedium),
            const Text(
              'Abra o app de IA e cole. Os dados saem mascarados (sem nome, '
              'documento, e-mail ou telefone).',
            ),
            const SizedBox(height: ConcreteSpacing.sm),
            Wrap(
              spacing: ConcreteSpacing.sm,
              children: [
                for (final (name, url) in assistantCopyTargets)
                  OutlinedButton(
                    onPressed: () =>
                        ref.read(urlOpenerProvider).open(Uri.parse(url)),
                    child: Text('Abrir $name'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
