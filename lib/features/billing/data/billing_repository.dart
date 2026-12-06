import 'dart:typed_data';

import '../../../core/network/api_client.dart';
import '../../subscription/domain/plan_offer.dart';
import '../domain/billing_models.dart';

/// Cobrança (`/v1/billing`). Só é usado dentro de código protegido por `kBillingUiCompiled`.
class BillingRepository {
  BillingRepository(this._api);

  final ApiClient _api;

  /// `POST /v1/billing/quotes`: o servidor calcula o valor (válido por 15 min).
  Future<Quote> quote({
    required String planCode,
    required BillingCycle cycle,
  }) async {
    final json = await _api.send(
      'POST',
      '/v1/billing/quotes',
      body: {
        'planCode': planCode,
        'cycle': cycle == BillingCycle.annual ? 'ANNUAL' : 'MONTHLY',
        'method': 'PIX',
      },
    );
    return Quote.fromJson(json!);
  }

  /// `POST /v1/billing/pix-charges`. Idempotente pela cotação: repetir é seguro.
  Future<Invoice> createPixCharge(String quoteId) async {
    final json = await _api.send(
      'POST',
      '/v1/billing/pix-charges',
      body: {'quoteId': quoteId},
    );
    return Invoice.fromJson(json!);
  }

  Future<List<Invoice>> invoices() async {
    final list = await _api.getJsonList('/v1/billing/invoices');
    return [
      for (final item in list) Invoice.fromJson(item as Map<String, dynamic>),
    ];
  }

  Future<Invoice> invoice(String invoiceId) async => Invoice.fromJson(
    await _api.getJson(
      '/v1/billing/invoices/${Uri.encodeComponent(invoiceId)}',
    ),
  );

  /// `GET /v1/billing/profile`: dados de faturamento (`version` 0 = ainda vazio).
  Future<BillingProfile> profile() async =>
      BillingProfile.fromJson(await _api.getJson('/v1/billing/profile'));

  /// `PUT /v1/billing/profile` (step-up). [version] é a versão lida; outra dá 409.
  Future<BillingProfile> saveProfile(BillingProfileInput input) async =>
      BillingProfile.fromJson(
        (await _api.send('PUT', '/v1/billing/profile', body: input.toJson()))!,
      );

  /// PDF do recibo (baixado com o token no cabeçalho; nunca token na URL).
  Future<Uint8List> receipt(String invoiceId) => _api.getBytes(
    '/v1/billing/invoices/${Uri.encodeComponent(invoiceId)}/receipt',
    accept: 'application/pdf',
  );
}
