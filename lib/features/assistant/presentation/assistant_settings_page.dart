import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../auth/presentation/step_up.dart';
import '../application/assistant_providers.dart';
import '../domain/assistant_models.dart';
import 'consent_dialog.dart';

/// `/configuracoes/ia`: política da empresa (admin, com MFA recente), créditos do mês,
/// consentimentos da pessoa e a chave própria (BYOK).
class AssistantSettingsPage extends ConsumerWidget {
  const AssistantSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Assistente de IA')),
      body: session == null
          ? const SignedOutView()
          : switch (ref.watch(assistantSettingsProvider)) {
              AsyncData(value: final s) => _Content(
                key: ValueKey(s.policy.version),
                settings: s,
              ),
              AsyncError(:final error) =>
                error is ApiProblem && error.code == 'unauthenticated'
                    ? const SignedOutView()
                    : ErrorView(
                        error: error,
                        onRetry: () =>
                            ref.invalidate(assistantSettingsProvider),
                      ),
              _ => const LoadingView(),
            },
    );
  }
}

class _Content extends ConsumerStatefulWidget {
  const _Content({super.key, required this.settings});

  final AssistantSettings settings;

  @override
  ConsumerState<_Content> createState() => _ContentState();
}

class _ContentState extends ConsumerState<_Content> {
  late AssistantPolicy _policy = widget.settings.policy;
  bool _saving = false;

  AssistantSettings get s => widget.settings;

  void _snack(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await withStepUp(
        context,
        ref,
        () => ref.read(assistantRepositoryProvider).updatePolicy(_policy),
      );
      ref.invalidate(assistantSettingsProvider);
      if (mounted) _snack('Assistente atualizado.');
    } on Object catch (e) {
      if (mounted) _snack(problemMessage(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _consent(AssistantProvider p, bool accept) async {
    if (accept && !await askAssistantConsent(context, p)) return;
    try {
      await ref.read(assistantRepositoryProvider).setConsent(p, accept);
      ref.invalidate(assistantSettingsProvider);
    } on Object catch (e) {
      if (mounted) _snack(problemMessage(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final usage = s.usage;
    final p = _policy;
    final changed = p != s.policy;

    Widget toggle(
      String title,
      String subtitle,
      bool value,
      ValueChanged<bool> onChanged, {
      bool enabled = true,
    }) => SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: s.canEdit && enabled && !_saving ? onChanged : null,
    );

    return ListView(
      padding: const EdgeInsets.all(ConcreteSpacing.md),
      children: [
        Text(
          'Resumo do cliente e sugestão de próxima ação. O assistente só sugere: '
          'nada é agendado ou enviado sem o seu toque.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: ConcreteSpacing.md),
        ConcreteBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Créditos de IA do mês', style: text.titleMedium),
              const SizedBox(height: ConcreteSpacing.xs),
              Text(
                '${usage.used} de ${usage.limit} usados (IA do Toni\'s)',
                style: text.bodyLarge?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              if (usage.exhausted)
                Text(
                  'Os créditos de IA acabaram. O app continua funcionando; '
                  'eles voltam no próximo mês.',
                  style: text.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              Text(
                '1 crédito por resumo. O limite cresce com as vagas do plano.',
                style: text.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: ConcreteSpacing.md),
        ConcreteBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Na empresa', style: text.titleMedium),
              if (!s.canEdit)
                Text(
                  'Só administradores alteram estas opções.',
                  style: text.bodySmall,
                ),
              toggle(
                'Assistente ligado',
                'Desligado, ninguém da empresa usa a IA.',
                p.enabled,
                (v) => setState(() => _policy = p.copyWith(enabled: v)),
              ),
              toggle(
                AssistantProvider.platform.label,
                s.platformAvailable
                    ? 'O servidor chama a IA e desconta os créditos da empresa.'
                    : 'Indisponível: o servidor está sem a chave da IA.',
                p.allowPlatform,
                (v) => setState(() => _policy = p.copyWith(allowPlatform: v)),
                enabled: p.enabled,
              ),
              toggle(
                AssistantProvider.byok.label,
                'Cada pessoa usa a própria chave, chamada direto do aparelho.',
                p.allowByok,
                (v) => setState(() => _policy = p.copyWith(allowByok: v)),
                enabled: p.enabled,
              ),
              toggle(
                AssistantProvider.copy.label,
                'Copia o pedido (mascarado) para colar em outro app de IA.',
                p.allowCopy,
                (v) => setState(() => _policy = p.copyWith(allowCopy: v)),
                enabled: p.enabled,
              ),
              if (s.canEdit)
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton(
                    onPressed: changed && !_saving ? _save : null,
                    child: Text(_saving ? 'Salvando…' : 'Salvar'),
                  ),
                ),
            ],
          ),
        ),
        if (s.policy.enabled) ...[
          const SizedBox(height: ConcreteSpacing.md),
          ConcreteBlock(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Seus consentimentos', style: text.titleMedium),
                Text(assistantDataNotice, style: text.bodySmall),
                for (final provider in AssistantProvider.values)
                  if (s.policy.allows(provider))
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(provider.label),
                      value: s.consented(provider),
                      onChanged: (v) => _consent(provider, v),
                    ),
              ],
            ),
          ),
        ],
        if (s.policy.allows(AssistantProvider.byok)) ...[
          const SizedBox(height: ConcreteSpacing.md),
          const _ByokKeyBlock(),
        ],
      ],
    );
  }
}

class _ByokKeyBlock extends ConsumerStatefulWidget {
  const _ByokKeyBlock();

  @override
  ConsumerState<_ByokKeyBlock> createState() => _ByokKeyBlockState();
}

class _ByokKeyBlockState extends ConsumerState<_ByokKeyBlock> {
  final _key = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final value = _key.text.trim();
    if (!value.startsWith('sk-ant-') || value.length < 20) {
      setState(() => _error = 'A chave da Anthropic começa com "sk-ant-".');
      return;
    }
    await ref.read(byokKeyProvider.notifier).save(value);
    _key.clear();
    if (mounted) setState(() => _error = null);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final stored = ref.watch(byokKeyProvider).value;
    return ConcreteBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sua chave da Anthropic', style: text.titleMedium),
          Text(
            kIsWeb
                ? 'Fica só nesta aba do navegador e some ao recarregar. Nunca vai para o '
                      'servidor do Toni\'s.'
                : 'Fica guardada só neste aparelho, cifrada. Nunca vai para o servidor '
                      'do Toni\'s.',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          if (stored != null) ...[
            Text(
              'Chave salva (termina em ${stored.substring(stored.length - 4)}).',
            ),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton(
                onPressed: () => ref.read(byokKeyProvider.notifier).save(null),
                child: const Text('Remover chave'),
              ),
            ),
          ] else ...[
            TextField(
              controller: _key,
              obscureText: true,
              autocorrect: false,
              enableSuggestions: false,
              decoration: InputDecoration(
                labelText: 'Chave (sk-ant-…)',
                errorText: _error,
              ),
            ),
            const SizedBox(height: ConcreteSpacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: _save,
                child: const Text('Salvar chave'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
