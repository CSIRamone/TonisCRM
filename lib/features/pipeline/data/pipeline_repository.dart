import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/pipeline_models.dart';

/// `/v1/pipeline/*` e `/v1/opportunities*`. O servidor decide o que cada papel vê.
class PipelineRepository {
  PipelineRepository(this._api);

  final ApiClient _api;

  static const pageSize = 50;

  Future<List<PipelineStage>> stages() async => [
    for (final s in await _api.getJsonList('/v1/pipeline/stages'))
      PipelineStage.fromJson(s as Map<String, dynamic>),
  ];

  /// Lista inteira, na ordem. Sem `stageId`, cria; etapas ausentes são arquivadas.
  Future<List<PipelineStage>> replaceStages(
    List<({String? stageId, String name})> stages,
  ) async => [
    for (final s in await _api.sendForList(
      'PUT',
      '/v1/pipeline/stages',
      body: {
        'stages': [
          for (final s in stages) {'stageId': ?s.stageId, 'name': s.name},
        ],
      },
    ))
      PipelineStage.fromJson(s as Map<String, dynamic>),
  ];

  Future<PipelineBoard> board({String? ownerId}) async =>
      PipelineBoard.fromJson(
        await _api.getJson('/v1/pipeline/board', query: {'ownerId': ?ownerId}),
      );

  Future<OpportunityPage> list({
    OpportunityStatus? status,
    String? customerId,
    int offset = 0,
  }) async => OpportunityPage.fromJson(
    await _api.getJson(
      '/v1/opportunities',
      query: {
        'status': ?status?.wire,
        'customerId': ?customerId,
        'limit': '$pageSize',
        if (offset > 0) 'offset': '$offset',
      },
    ),
  );

  Future<Opportunity> get(String id) async =>
      Opportunity.fromJson(await _api.getJson('/v1/opportunities/$id'));

  Future<Opportunity> create(
    OpportunityDraft draft, {
    required String idempotencyKey,
  }) async => _opportunity(
    await _api.send(
      'POST',
      '/v1/opportunities',
      body: draft.toJson(),
      idempotencyKey: idempotencyKey,
    ),
  );

  Future<Opportunity> update(
    String id,
    OpportunityDraft draft,
    int version,
  ) async => _opportunity(
    await _api.send(
      'PUT',
      '/v1/opportunities/$id',
      body: draft.toJson(version: version),
    ),
  );

  Future<Opportunity> move(String id, String stageId) async => _opportunity(
    await _api.send(
      'POST',
      '/v1/opportunities/$id/move',
      body: {'stageId': stageId},
    ),
  );

  Future<Opportunity> win(String id) async =>
      _opportunity(await _api.send('POST', '/v1/opportunities/$id/win'));

  Future<Opportunity> lose(String id, LostReason reason, String? note) async =>
      _opportunity(
        await _api.send(
          'POST',
          '/v1/opportunities/$id/lose',
          body: {'reason': reason.wire, 'note': ?note},
        ),
      );

  Future<Opportunity> reopen(String id) async =>
      _opportunity(await _api.send('POST', '/v1/opportunities/$id/reopen'));

  Future<Opportunity> addActivity(
    String id,
    ActivityKind kind,
    String body,
  ) async => _opportunity(
    await _api.send(
      'POST',
      '/v1/opportunities/$id/activities',
      body: {'kind': kind.wire, 'body': body},
    ),
  );

  static Opportunity _opportunity(Map<String, dynamic>? body) =>
      Opportunity.fromJson(body ?? (throw const UnexpectedResponse(204)));
}
