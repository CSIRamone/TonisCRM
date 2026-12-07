import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../domain/assistant_models.dart';
import '../domain/suggestion_parser.dart';

/// Falha ao chamar a IA com a chave própria. O texto nunca inclui a chave nem o pedido.
final class ByokFailure implements Exception {
  const ByokFailure(this.kind);

  final ByokFailureKind kind;

  @override
  String toString() => 'ByokFailure(${kind.name})';
}

enum ByokFailureKind {
  invalidKey('A chave foi recusada. Confira em Configurações › Assistente.'),
  noCredits(
    'A sua conta da Anthropic está sem saldo ou limite. O app continua funcionando.',
  ),
  rateLimited('Muitos pedidos na sua chave. Tente de novo em instantes.'),
  refused('A IA não quis responder a este pedido.'),
  invalidOutput('A IA respondeu fora do formato esperado. Tente de novo.'),
  unavailable('Não foi possível falar com a IA agora. Tente de novo.');

  const ByokFailureKind(this.message);

  final String message;
}

/// Chamada direta à API da Anthropic com a chave do próprio usuário (BYOK).
///
/// O pedido vem pronto e mascarado do servidor (`/assistant/context`); a resposta é
/// validada aqui pelo mesmo esquema e saneada como a do servidor.
class AnthropicDirectClient {
  AnthropicDirectClient(this._http, {Uri? endpoint})
    : _endpoint =
          endpoint ?? Uri.parse('https://api.anthropic.com/v1/messages');

  static const model = 'claude-opus-5-5';
  static const apiVersion = '2026-10-21';

  final http.Client _http;
  final Uri _endpoint;

  Future<AssistantSuggestion> suggest(
    String apiKey,
    AssistantContext context,
  ) async {
    final Object? schema;
    try {
      schema = jsonDecode(context.schema);
    } on FormatException {
      throw const ByokFailure(ByokFailureKind.invalidOutput);
    }
    final http.Response response;
    try {
      response = await _http
          .post(
            _endpoint,
            headers: {
              'content-type': 'application/json',
              'x-api-key': apiKey,
              'anthropic-version': apiVersion,
              // No navegador a chamada sai direto da página (a chave fica só nesta aba).
              if (kIsWeb) 'anthropic-dangerous-direct-browser-access': 'true',
            },
            body: jsonEncode({
              'model': model,
              'max_tokens': 16000,
              'system': context.system,
              'messages': [
                {'role': 'user', 'content': context.prompt},
              ],
              'output_config': {
                'effort': 'low',
                'format': {'type': 'json_schema', 'schema': schema},
              },
            }),
          )
          .timeout(const Duration(seconds: 120));
    } on Exception {
      throw const ByokFailure(ByokFailureKind.unavailable);
    }
    switch (response.statusCode) {
      case 200:
        break;
      case 401 || 403:
        throw const ByokFailure(ByokFailureKind.invalidKey);
      case 402:
        throw const ByokFailure(ByokFailureKind.noCredits);
      case 429:
        throw const ByokFailure(ByokFailureKind.rateLimited);
      case 400:
        // Saldo insuficiente chega como 400 com mensagem de "credit balance".
        final low = response.body.toLowerCase();
        throw ByokFailure(
          low.contains('credit') || low.contains('billing')
              ? ByokFailureKind.noCredits
              : ByokFailureKind.unavailable,
        );
      default:
        throw const ByokFailure(ByokFailureKind.unavailable);
    }
    final Object? body;
    try {
      body = jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      throw const ByokFailure(ByokFailureKind.invalidOutput);
    }
    if (body is! Map<String, dynamic>) {
      throw const ByokFailure(ByokFailureKind.invalidOutput);
    }
    if (body['stop_reason'] == 'refusal') {
      throw const ByokFailure(ByokFailureKind.refused);
    }
    final content = body['content'];
    final text = StringBuffer();
    if (content is List) {
      for (final block in content) {
        if (block is Map<String, dynamic> && block['type'] == 'text') {
          final t = block['text'];
          if (t is String) text.write(t);
        }
      }
    }
    try {
      return SuggestionParser.parse(text.toString());
    } on InvalidSuggestion {
      throw const ByokFailure(ByokFailureKind.invalidOutput);
    }
  }
}
