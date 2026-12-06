import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/sales_models.dart';

/// `/v1/products*` e `/v1/sales*`. O servidor decide preços, totais e o que cada papel vê.
class SalesRepository {
  SalesRepository(this._api);

  final ApiClient _api;

  static const pageSize = 50;

  Future<ProductPage> products({
    String search = '',
    bool archived = false,
    int offset = 0,
  }) async => ProductPage.fromJson(
    await _api.getJson(
      '/v1/products',
      query: {
        if (search.trim().isNotEmpty) 'q': search.trim(),
        if (archived) 'archived': 'true',
        'limit': '$pageSize',
        if (offset > 0) 'offset': '$offset',
      },
    ),
  );

  Future<Product> createProduct(
    ProductDraft draft, {
    required String idempotencyKey,
  }) async => Product.fromJson(
    _required(
      await _api.send(
        'POST',
        '/v1/products',
        body: draft.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  Future<Product> updateProduct(
    String id,
    ProductDraft draft,
    int version,
  ) async => Product.fromJson(
    _required(
      await _api.send(
        'PUT',
        '/v1/products/$id',
        body: draft.toJson(version: version),
      ),
    ),
  );

  Future<Product> setProductArchived(
    String id, {
    required bool archived,
  }) async => Product.fromJson(
    _required(
      await _api.send(
        'POST',
        '/v1/products/$id/${archived ? 'archive' : 'unarchive'}',
      ),
    ),
  );

  Future<SalePage> sales({SaleStatus? status, int offset = 0}) async =>
      SalePage.fromJson(
        await _api.getJson(
          '/v1/sales',
          query: {
            'status': ?status?.wire,
            'limit': '$pageSize',
            if (offset > 0) 'offset': '$offset',
          },
        ),
      );

  Future<Sale> get(String id) async =>
      Sale.fromJson(await _api.getJson('/v1/sales/$id'));

  Future<Sale> create(
    SaleDraft draft, {
    required String idempotencyKey,
  }) async => Sale.fromJson(
    _required(
      await _api.send(
        'POST',
        '/v1/sales',
        body: draft.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  Future<Sale> update(String id, SaleDraft draft, int version) async =>
      Sale.fromJson(
        _required(
          await _api.send(
            'PUT',
            '/v1/sales/$id',
            body: draft.toJson(version: version),
          ),
        ),
      );

  Future<Sale> close(String id) async =>
      Sale.fromJson(_required(await _api.send('POST', '/v1/sales/$id/close')));

  Future<Sale> cancel(String id, String reason) async => Sale.fromJson(
    _required(
      await _api.send('POST', '/v1/sales/$id/cancel', body: {'reason': reason}),
    ),
  );

  static Map<String, dynamic> _required(Map<String, dynamic>? body) =>
      body ?? (throw const UnexpectedResponse(204));
}
