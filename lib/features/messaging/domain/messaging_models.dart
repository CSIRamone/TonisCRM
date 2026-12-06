import 'package:freezed_annotation/freezed_annotation.dart';

part 'messaging_models.freezed.dart';
part 'messaging_models.g.dart';

@freezed
abstract class MessageTemplate with _$MessageTemplate {
  const factory MessageTemplate({
    required String templateId,
    required String name,
    required String body,
    required int version,
  }) = _MessageTemplate;

  factory MessageTemplate.fromJson(Map<String, dynamic> json) =>
      _$MessageTemplateFromJson(json);
}

/// Contato registrado ("Você enviou?" → sim). Sem texto nem telefone.
@freezed
abstract class ContactLogEntry with _$ContactLogEntry {
  const factory ContactLogEntry({
    required String logId,
    required String customerId,
    String? opportunityId,
    required String channel,
    String? templateId,
    String? templateName,
    required String actorId,
    String? actorName,
    required DateTime createdAt,
  }) = _ContactLogEntry;

  factory ContactLogEntry.fromJson(Map<String, dynamic> json) =>
      _$ContactLogEntryFromJson(json);
}

/// Para quem vai a mensagem. O telefone fica só no aparelho (não vai para o servidor).
final class WhatsAppTarget {
  const WhatsAppTarget({
    required this.customerId,
    required this.customerName,
    required this.phone,
    this.contactName,
    this.opportunityId,
  });

  final String customerId;
  final String customerName;
  final String? contactName;

  /// Só dígitos, como o servidor guarda (com 55 na frente, normalmente).
  final String phone;
  final String? opportunityId;
}

/// Marcadores dos modelos, preenchidos no aparelho.
abstract final class Placeholders {
  static const all = ['{cliente}', '{contato}', '{vendedor}', '{empresa}'];

  static String fill(
    String body, {
    required String customer,
    String? contact,
    required String seller,
    required String company,
  }) => body
      .replaceAll('{cliente}', customer)
      .replaceAll('{contato}', contact ?? customer)
      .replaceAll('{vendedor}', seller)
      .replaceAll('{empresa}', company);
}

/// Link `wa.me` para o WhatsApp de quem envia. `null` se o número não servir.
Uri? whatsAppUri(String phone, String text) {
  var digits = phone.replaceAll(RegExp(r'\D'), '');
  // Número nacional (DDD + número): põe o código do Brasil.
  if (digits.length == 10 || digits.length == 11) digits = '55$digits';
  if (digits.length < 12 || digits.length > 15) return null;
  return text.isEmpty
      ? Uri.https('wa.me', '/$digits')
      : Uri.https('wa.me', '/$digits', {'text': text});
}
