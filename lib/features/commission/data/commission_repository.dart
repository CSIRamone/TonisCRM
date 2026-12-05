import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/commission_models.dart';

/// Configurações e comissões. Escritas exigem step-up no servidor (`step-up-required`).
class CommissionRepository {
  CommissionRepository(this._api);

  final ApiClient _api;

  Future<OrgSettings> settings() async =>
      OrgSettings.fromJson(await _api.getJson('/v1/settings'));

  Future<OrgSettings> updateSettings({
    required Segment segment,
    required CommissionBase commissionBase,
    required int defaultCommissionBps,
    required bool goalsEnabled,
  }) async {
    final body = await _api.send(
      'PUT',
      '/v1/settings',
      body: {
        'segment': segment.wire,
        'commissionBase': commissionBase.wire,
        'defaultCommissionBps': defaultCommissionBps,
        'goalsEnabled': goalsEnabled,
      },
    );
    if (body == null) throw const UnexpectedResponse(204);
    return OrgSettings.fromJson(body);
  }

  Future<List<CommissionRule>> rules() async => [
    for (final r in await _api.getJsonList('/v1/commission-rules'))
      CommissionRule.fromJson(r as Map<String, dynamic>),
  ];

  Future<CommissionRule> setRule(
    RuleScope scope,
    String targetId,
    int rateBps,
  ) async {
    final body = await _api.send(
      'PUT',
      _rulePath(scope, targetId),
      body: {'rateBps': rateBps},
    );
    if (body == null) throw const UnexpectedResponse(204);
    return CommissionRule.fromJson(body);
  }

  Future<void> removeRule(RuleScope scope, String targetId) =>
      _api.send('DELETE', _rulePath(scope, targetId));

  Future<List<CommissionEntry>> commissions({CommissionStatus? status}) async =>
      [
        for (final c in await _api.getJsonList(
          '/v1/commissions',
          query: status == null ? null : {'status': status.wire},
        ))
          CommissionEntry.fromJson(c as Map<String, dynamic>),
      ];

  Future<CommissionEntry> approve(String commissionId) async {
    final body = await _api.send(
      'POST',
      '/v1/commissions/${Uri.encodeComponent(commissionId)}/approve',
    );
    if (body == null) throw const UnexpectedResponse(204);
    return CommissionEntry.fromJson(body);
  }

  Future<CommissionEntry> reject(String commissionId, String reason) async {
    final body = await _api.send(
      'POST',
      '/v1/commissions/${Uri.encodeComponent(commissionId)}/reject',
      body: {'reason': reason},
    );
    if (body == null) throw const UnexpectedResponse(204);
    return CommissionEntry.fromJson(body);
  }

  static String _rulePath(RuleScope scope, String targetId) =>
      '/v1/commission-rules/${scope.path}/${Uri.encodeComponent(targetId)}';
}
