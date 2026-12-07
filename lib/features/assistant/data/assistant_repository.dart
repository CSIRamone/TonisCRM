import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/assistant_models.dart';
import '../domain/suggestion_parser.dart';

/// `/v1/assistant/*` e `/v1/customers/{id}/assistant/*`.
class AssistantRepository {
  AssistantRepository(this._api);

  final ApiClient _api;

  Future<AssistantSettings> settings() async =>
      AssistantSettings.fromJson(await _api.getJson('/v1/assistant/settings'));

  Future<AssistantPolicy> updatePolicy(AssistantPolicy policy) async {
    final body = await _api.send(
      'PUT',
      '/v1/assistant/policy',
      body: policy.toJson(),
    );
    return AssistantPolicy.fromJson(
      body ?? (throw const UnexpectedResponse(204)),
    );
  }

  Future<void> setConsent(AssistantProvider provider, bool accepted) async {
    await _api.send(
      accepted ? 'PUT' : 'DELETE',
      '/v1/assistant/consents/${provider.wire}',
    );
  }

  /// Pedido mascarado para BYOK ou "copiar" (o servidor registra o uso, sem conteúdo).
  Future<AssistantContext> context(
    String customerId,
    AssistantProvider provider,
  ) async {
    final body = await _api.send(
      'POST',
      '/v1/customers/$customerId/assistant/context',
      body: {'provider': provider.wire},
    );
    return AssistantContext.fromJson(
      body ?? (throw const UnexpectedResponse(204)),
    );
  }

  /// IA do Toni's: o servidor chama, valida e desconta 1 crédito.
  Future<AssistantSuggestion> summary(String customerId) async {
    final body = await _api.send(
      'POST',
      '/v1/customers/$customerId/assistant/summary',
    );
    if (body == null) throw const UnexpectedResponse(204);
    final usage = body['usage'];
    return SuggestionParser.fromMap(
      body,
      usage: usage is Map<String, dynamic>
          ? AssistantUsage.fromJson(usage)
          : null,
    );
  }
}
