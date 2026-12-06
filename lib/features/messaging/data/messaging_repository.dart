import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/messaging_models.dart';

/// `/v1/message-templates*` e `/v1/contact-log`.
class MessagingRepository {
  MessagingRepository(this._api);

  final ApiClient _api;

  Future<List<MessageTemplate>> templates() async => [
    for (final t in await _api.getJsonList('/v1/message-templates'))
      MessageTemplate.fromJson(t as Map<String, dynamic>),
  ];

  Future<MessageTemplate> createTemplate(String name, String body) async =>
      _template(
        await _api.send(
          'POST',
          '/v1/message-templates',
          body: {'name': name, 'body': body},
        ),
      );

  Future<MessageTemplate> updateTemplate(
    String id,
    String name,
    String body,
    int version,
  ) async => _template(
    await _api.send(
      'PUT',
      '/v1/message-templates/$id',
      body: {'name': name, 'body': body, 'version': version},
    ),
  );

  Future<void> archiveTemplate(String id) async {
    await _api.send('POST', '/v1/message-templates/$id/archive');
  }

  /// Só ids: nem o texto nem o telefone saem do aparelho.
  Future<ContactLogEntry> record({
    required String customerId,
    String? opportunityId,
    String? templateId,
    required String idempotencyKey,
  }) async {
    final body = await _api.send(
      'POST',
      '/v1/contact-log',
      body: {
        'customerId': customerId,
        'opportunityId': ?opportunityId,
        'channel': 'WHATSAPP',
        'templateId': ?templateId,
      },
      idempotencyKey: idempotencyKey,
    );
    return ContactLogEntry.fromJson(
      body ?? (throw const UnexpectedResponse(204)),
    );
  }

  Future<List<ContactLogEntry>> log(String customerId) async => [
    for (final e in await _api.getJsonList(
      '/v1/contact-log',
      query: {'customerId': customerId},
    ))
      ContactLogEntry.fromJson(e as Map<String, dynamic>),
  ];

  static MessageTemplate _template(Map<String, dynamic>? body) =>
      MessageTemplate.fromJson(body ?? (throw const UnexpectedResponse(204)));
}
