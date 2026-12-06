import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/dashboard_models.dart';

/// `/v1/dashboard` e `/v1/goals*`. Os números são calculados no servidor.
class DashboardRepository {
  DashboardRepository(this._api);

  final ApiClient _api;

  Future<Dashboard> dashboard(Month month) async => Dashboard.fromJson(
    await _api.getJson('/v1/dashboard', query: {'month': month.wire}),
  );

  Future<Goals> goals(Month month) async => Goals.fromJson(
    await _api.getJson('/v1/goals', query: {'month': month.wire}),
  );

  /// Meta de vendas do membro no mês, em centavos (`null` tira a meta). É uma meta,
  /// não uma cobrança: o realizado continua vindo do servidor.
  Future<MemberGoal> setGoal(
    Month month,
    String memberId,
    int? targetCents,
  ) async => MemberGoal.fromJson(
    await _api.send(
          'PUT',
          '/v1/goals/${month.wire}/$memberId',
          body: {'targetCents': targetCents},
        ) ??
        (throw const UnexpectedResponse(204)),
  );
}
