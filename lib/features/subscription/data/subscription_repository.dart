import '../../../core/network/api_client.dart';
import '../domain/plan_offer.dart';
import '../domain/subscription_view.dart';

class SubscriptionRepository {
  SubscriptionRepository(this._api);

  final ApiClient _api;

  /// `GET /v1/subscription`: visão admin ou neutra conforme o papel (decidido no servidor).
  Future<SubscriptionView> current() async =>
      SubscriptionView.fromJson(await _api.getJson('/v1/subscription'));

  /// `GET /v1/catalog/plans`. A build iOS nunca chama (UI de preço não compilada).
  Future<List<PlanOffer>> plans() async {
    final list = await _api.getJsonList('/v1/catalog/plans');
    return [
      for (final item in list) PlanOffer.fromJson(item as Map<String, dynamic>),
    ];
  }
}
