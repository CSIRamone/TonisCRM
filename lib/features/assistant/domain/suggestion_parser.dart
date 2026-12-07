import 'dart:convert';

import 'assistant_models.dart';

/// Saída inválida da IA (não é JSON, fora do esquema ou sem resumo).
final class InvalidSuggestion implements Exception {
  const InvalidSuggestion(this.reason);

  final String reason;

  @override
  String toString() => 'InvalidSuggestion($reason)';
}

/// Valida e saneia a resposta da IA, igual ao servidor (`SuggestionParser`).
///
/// A saída é tratada como não confiável (prompt injection): ação fora da allowlist sai,
/// prazo vai para 0..30 dias, no máximo 3 ações, e links, e-mails, documentos e telefones
/// viram marcadores. A tela mostra só texto (sem link nem imagem).
abstract final class SuggestionParser {
  static const maxActions = 3;
  static const maxSummary = 800;
  static const maxTitle = 120;
  static const maxReason = 200;
  static const maxInDays = 30;

  static AssistantSuggestion parse(String raw, {AssistantUsage? usage}) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw.trim());
    } on FormatException {
      throw const InvalidSuggestion('not-json');
    }
    return fromMap(decoded, usage: usage);
  }

  static AssistantSuggestion fromMap(Object? decoded, {AssistantUsage? usage}) {
    if (decoded is! Map<String, dynamic>) {
      throw const InvalidSuggestion('schema');
    }
    final summaryRaw = decoded['summary'];
    final actionsRaw = decoded['nextActions'];
    if (summaryRaw is! String || actionsRaw is! List) {
      throw const InvalidSuggestion('schema');
    }
    final summary = OutputMasker.sanitize(summaryRaw, maxSummary);
    if (summary.isEmpty) throw const InvalidSuggestion('empty-summary');
    final actions = <AssistantAction>[];
    for (final a in actionsRaw) {
      if (actions.length == maxActions) break;
      if (a is! Map<String, dynamic>) continue;
      final rawKind = a['kind'];
      final kind = rawKind is String
          ? AssistantActionKind.fromWire(rawKind)
          : null;
      final title = a['title'];
      if (kind == null || title is! String) continue;
      final cleanTitle = OutputMasker.sanitize(title, maxTitle);
      if (cleanTitle.isEmpty) continue;
      final days = a['inDays'];
      final reason = a['reason'];
      actions.add(
        AssistantAction(
          kind: kind,
          title: cleanTitle,
          inDays: days is num ? days.toInt().clamp(0, maxInDays) : 0,
          reason: reason is String
              ? OutputMasker.sanitize(reason, maxReason)
              : '',
        ),
      );
    }
    return AssistantSuggestion(
      summary: summary,
      nextActions: actions,
      usage: usage,
    );
  }
}

/// Mesmo mascaramento do servidor (`Masker`), para a saída da IA chamada do aparelho.
abstract final class OutputMasker {
  static final _url = RegExp(r'\b(?:https?://|www\.)\S+', caseSensitive: false);
  static final _email = RegExp(
    r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}',
  );
  static final _cnpj = RegExp(
    r'\b[0-9A-Za-z]{2}\.?[0-9A-Za-z]{3}\.?[0-9A-Za-z]{3}/?[0-9A-Za-z]{4}-?\d{2}\b',
  );
  static final _cpf = RegExp(r'\b\d{3}\.?\d{3}\.?\d{3}-?\d{2}\b');
  static final _phone = RegExp(r'(?:\+?\d[\s().-]*){8,}');
  static final _spaces = RegExp(r'\s+');

  static String sanitize(String text, int maxLength) {
    var s = text
        .replaceAll(_url, '[link]')
        .replaceAll(_email, '[e-mail]')
        .replaceAll(_cnpj, '[documento]')
        .replaceAll(_cpf, '[documento]')
        .replaceAll(_phone, '[número]')
        .replaceAll(_spaces, ' ')
        .trim();
    if (s.length > maxLength) s = '${s.substring(0, maxLength - 1)}…';
    return s;
  }
}
