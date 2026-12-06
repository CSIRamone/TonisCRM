import '../../../core/network/api_client.dart';
import '../domain/plan_change.dart';
import '../domain/plan_offer.dart';
import '../domain/subscription_view.dart';

class SubscriptionRepository {
  SubscriptionRepository(this._api);

  final ApiClient _api;

  /// `GET /v1/subscription`: visão admin ou neutra conforme o papel (decidido no servidor).
  Future<SubscriptionView> current() async =>
      SubscriptionView.fromJson(await _api.getJson('/v1/subscription'));

  /// `POST /v1/subscription/cancellation` (só o titular, com step-up). Repetir é seguro.
  Future<SubscriptionView> cancel(CancelReason reason) async =>
      SubscriptionView.fromJson(
        (await _api.send(
          'POST',
          '/v1/subscription/cancellation',
          body: {'reason': reason.wire},
        ))!,
      );

  /// `DELETE /v1/subscription/cancellation`: desfaz o cancelamento agendado.
  Future<SubscriptionView> resume() async => SubscriptionView.fromJson(
    (await _api.send('DELETE', '/v1/subscription/cancellation'))!,
  );

  /// `GET /v1/catalog/plans`. A build iOS nunca chama (UI de preço não compilada).
  Future<List<PlanOffer>> plans() async {
    final list = await _api.getJsonList('/v1/catalog/plans');
    return [
      for (final item in list) PlanOffer.fromJson(item as Map<String, dynamic>),
    ];
  }
}
