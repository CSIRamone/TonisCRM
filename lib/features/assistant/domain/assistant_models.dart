import 'package:freezed_annotation/freezed_annotation.dart';

part 'assistant_models.freezed.dart';
part 'assistant_models.g.dart';

/// Como a pessoa usa a IA. O admin liga ou desliga cada um na empresa.
enum AssistantProvider {
  /// IA do Toni's: o servidor chama, com cota de créditos da empresa.
  @JsonValue('PLATFORM')
  platform('PLATFORM', 'IA do Toni\'s'),

  /// Chave própria (Anthropic), chamada direto deste aparelho.
  @JsonValue('BYOK')
  byok('BYOK', 'Minha chave (Anthropic)'),

  /// Copiar o pedido e colar em outro app de IA.
  @JsonValue('COPY')
  copy('COPY', 'Copiar e abrir outro app');

  const AssistantProvider(this.wire, this.label);

  final String wire;
  final String label;
}

@freezed
abstract class AssistantPolicy with _$AssistantPolicy {
  const factory AssistantPolicy({
    required bool enabled,
    required bool allowPlatform,
    required bool allowByok,
    required bool allowCopy,
    required int version,
  }) = _AssistantPolicy;

  const AssistantPolicy._();

  factory AssistantPolicy.fromJson(Map<String, dynamic> json) =>
      _$AssistantPolicyFromJson(json);

  bool allows(AssistantProvider p) =>
      enabled &&
      switch (p) {
        AssistantProvider.platform => allowPlatform,
        AssistantProvider.byok => allowByok,
        AssistantProvider.copy => allowCopy,
      };
}

@freezed
abstract class AssistantUsage with _$AssistantUsage {
  const factory AssistantUsage({
    required String month,
    required int used,
    required int limit,
  }) = _AssistantUsage;

  const AssistantUsage._();

  factory AssistantUsage.fromJson(Map<String, dynamic> json) =>
      _$AssistantUsageFromJson(json);

  int get remaining => (limit - used).clamp(0, limit);
  bool get exhausted => used >= limit;
}

@freezed
abstract class AssistantSettings with _$AssistantSettings {
  const factory AssistantSettings({
    required AssistantPolicy policy,
    required bool platformAvailable,
    required List<String> consents,
    required AssistantUsage usage,
    required int termsVersion,
    required bool canEdit,
  }) = _AssistantSettings;

  const AssistantSettings._();

  factory AssistantSettings.fromJson(Map<String, dynamic> json) =>
      _$AssistantSettingsFromJson(json);

  bool consented(AssistantProvider p) => consents.contains(p.wire);
}

/// Pedido já mascarado, para BYOK e "copiar". O esquema vem como texto JSON.
@freezed
abstract class AssistantContext with _$AssistantContext {
  const factory AssistantContext({
    required String system,
    required String prompt,
    required String schema,
    required int termsVersion,
  }) = _AssistantContext;

  factory AssistantContext.fromJson(Map<String, dynamic> json) =>
      _$AssistantContextFromJson(json);
}

/// Tipos de ação que o assistente pode propor (allowlist). Ele só propõe.
enum AssistantActionKind {
  call('CALL', 'Ligação'),
  visit('VISIT', 'Visita'),
  meeting('MEETING', 'Reunião'),
  task('TASK', 'Tarefa'),
  whatsapp('WHATSAPP', 'WhatsApp');

  const AssistantActionKind(this.wire, this.label);

  final String wire;
  final String label;

  static AssistantActionKind? fromWire(String? wire) {
    for (final k in values) {
      if (k.wire == wire) return k;
    }
    return null;
  }
}

final class AssistantAction {
  const AssistantAction({
    required this.kind,
    required this.title,
    required this.inDays,
    required this.reason,
  });

  final AssistantActionKind kind;
  final String title;
  final int inDays;
  final String reason;
}

final class AssistantSuggestion {
  const AssistantSuggestion({
    required this.summary,
    required this.nextActions,
    this.usage,
  });

  final String summary;
  final List<AssistantAction> nextActions;

  /// Só na IA do Toni's (créditos depois deste pedido).
  final AssistantUsage? usage;
}
