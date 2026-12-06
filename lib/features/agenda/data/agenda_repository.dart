import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/agenda_models.dart';

/// `/v1/agenda*`. O servidor decide o que cada papel vê.
class AgendaRepository {
  AgendaRepository(this._api);

  final ApiClient _api;

  Future<List<AgendaItem>> range(DateTime from, DateTime to) async => [
    for (final i in await _api.getJsonList(
      '/v1/agenda',
      query: {
        'from': from.toUtc().toIso8601String(),
        'to': to.toUtc().toIso8601String(),
      },
    ))
      AgendaItem.fromJson(i as Map<String, dynamic>),
  ];

  Future<List<AgendaItem>> overdue() async => [
    for (final i in await _api.getJsonList('/v1/agenda/overdue'))
      AgendaItem.fromJson(i as Map<String, dynamic>),
  ];

  Future<AgendaItem> get(String id) async =>
      AgendaItem.fromJson(await _api.getJson('/v1/agenda/$id'));

  /// Devolve o primeiro compromisso e quantos foram criados (recorrência).
  Future<(AgendaItem, int)> create(
    AgendaDraft draft, {
    required String idempotencyKey,
  }) async {
    final body = _required(
      await _api.send(
        'POST',
        '/v1/agenda',
        body: draft.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    );
    return (
      AgendaItem.fromJson(body['item'] as Map<String, dynamic>),
      body['occurrences'] as int,
    );
  }

  /// [idempotencyKey]: opcional online; a fila offline manda a mesma chave a cada tentativa.
  Future<AgendaItem> update(
    String id,
    AgendaDraft draft,
    int version, {
    String? idempotencyKey,
  }) async => _item(
    await _api.send(
      'PUT',
      '/v1/agenda/$id',
      body: draft.toJson(version: version),
      idempotencyKey: idempotencyKey,
    ),
  );

  Future<AgendaItem> done(
    String id,
    String? outcome, {
    String? idempotencyKey,
  }) async => _item(
    await _api.send(
      'POST',
      '/v1/agenda/$id/done',
      body: {'outcome': ?outcome},
      idempotencyKey: idempotencyKey,
    ),
  );

  Future<AgendaItem> reopen(String id, {String? idempotencyKey}) async => _item(
    await _api.send(
      'POST',
      '/v1/agenda/$id/reopen',
      idempotencyKey: idempotencyKey,
    ),
  );

  /// Devolve quantos foram cancelados.
  Future<int> cancel(
    String id, {
    bool following = false,
    String? idempotencyKey,
  }) async =>
      _required(
            await _api.send(
              'POST',
              '/v1/agenda/$id/cancel',
              body: cancelBody(following: following),
              idempotencyKey: idempotencyKey,
            ),
          )['canceled']
          as int;

  static Map<String, dynamic> cancelBody({required bool following}) => {
    'scope': following ? 'FOLLOWING' : 'THIS',
  };

  Future<AgendaItem> checkin(String id, CheckinPosition p) async => _item(
    await _api.send(
      'POST',
      '/v1/agenda/$id/check-in',
      body: {
        'latitude': p.latitude,
        'longitude': p.longitude,
        'accuracyMeters': ?p.accuracy,
      },
    ),
  );

  static AgendaItem _item(Map<String, dynamic>? body) =>
      AgendaItem.fromJson(_required(body));

  static Map<String, dynamic> _required(Map<String, dynamic>? body) =>
      body ?? (throw const UnexpectedResponse(204));
}
