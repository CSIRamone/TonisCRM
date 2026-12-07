import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/session/session.dart';
import '../data/anthropic_direct_client.dart';
import '../data/assistant_repository.dart';
import '../data/byok_key_store.dart';
import '../domain/assistant_models.dart';
import 'assistant_providers.dart';

part 'assistant_runner.g.dart';

/// Resultado de um pedido ao assistente.
sealed class AssistantOutcome {
  const AssistantOutcome();
}

/// Resumo e ações sugeridas (IA do Toni's ou chave própria).
final class SuggestionOutcome extends AssistantOutcome {
  const SuggestionOutcome(this.suggestion);

  final AssistantSuggestion suggestion;
}

/// "Copiar e abrir outro app": o texto pronto para colar.
final class CopyOutcome extends AssistantOutcome {
  const CopyOutcome(this.text);

  final String text;
}

/// Falta a chave própria neste aparelho.
final class ByokKeyMissing implements Exception {
  const ByokKeyMissing();
}

/// Executa o pedido pelo provedor escolhido. Só lê dados e devolve sugestões:
/// nenhuma ação é executada aqui.
class AssistantRunner {
  AssistantRunner({
    required AssistantRepository repository,
    required AnthropicDirectClient direct,
    required ByokKeyStore keys,
    required String? Function() memberId,
  }) : _repository = repository,
       _direct = direct,
       _keys = keys,
       _memberId = memberId;

  final AssistantRepository _repository;
  final AnthropicDirectClient _direct;
  final ByokKeyStore _keys;
  final String? Function() _memberId;

  Future<AssistantOutcome> run(
    String customerId,
    AssistantProvider provider,
  ) async {
    switch (provider) {
      case AssistantProvider.platform:
        return SuggestionOutcome(await _repository.summary(customerId));
      case AssistantProvider.byok:
        final member = _memberId();
        final key = member == null ? null : await _keys.read(member);
        if (key == null) throw const ByokKeyMissing();
        final context = await _repository.context(customerId, provider);
        return SuggestionOutcome(await _direct.suggest(key, context));
      case AssistantProvider.copy:
        final context = await _repository.context(customerId, provider);
        return CopyOutcome(copyText(context));
    }
  }

  /// Texto para colar em outro app: instruções, dados mascarados e o formato esperado.
  static String copyText(AssistantContext c) =>
      '${c.system}\n\n${c.prompt}\n\n'
      'Responda só com um JSON neste esquema:\n${c.schema}';
}

@riverpod
AssistantRunner assistantRunner(Ref ref) => AssistantRunner(
  repository: ref.watch(assistantRepositoryProvider),
  direct: ref.watch(anthropicDirectClientProvider),
  keys: ref.watch(byokKeyStoreProvider),
  memberId: () => ref.read(sessionControllerProvider)?.memberId,
);
