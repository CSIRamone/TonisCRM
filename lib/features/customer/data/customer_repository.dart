import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/customer_models.dart';

/// Filtro da lista de clientes.
final class CustomerQuery {
  const CustomerQuery({this.search = '', this.tag, this.archived = false});

  final String search;
  final String? tag;
  final bool archived;

  CustomerQuery copyWith({
    String? search,
    String? Function()? tag,
    bool? archived,
  }) => CustomerQuery(
    search: search ?? this.search,
    tag: tag == null ? this.tag : tag(),
    archived: archived ?? this.archived,
  );

  @override
  bool operator ==(Object other) =>
      other is CustomerQuery &&
      other.search == search &&
      other.tag == tag &&
      other.archived == archived;

  @override
  int get hashCode => Object.hash(search, tag, archived);
}

/// `/v1/customers*`. O servidor decide a carteira visível (vendedor vê só a sua).
class CustomerRepository {
  CustomerRepository(this._api);

  final ApiClient _api;

  static const pageSize = 50;

  Future<CustomerPage> list(CustomerQuery q, {int offset = 0}) async =>
      CustomerPage.fromJson(
        await _api.getJson(
          '/v1/customers',
          query: {
            if (q.search.trim().isNotEmpty) 'q': q.search.trim(),
            'tag': ?q.tag,
            if (q.archived) 'archived': 'true',
            'limit': '$pageSize',
            if (offset > 0) 'offset': '$offset',
          },
        ),
      );

  Future<List<CustomerTag>> tags() async => [
    for (final t in await _api.getJsonList('/v1/customer-tags'))
      CustomerTag.fromJson(t as Map<String, dynamic>),
  ];

  Future<Customer> get(String id) async =>
      Customer.fromJson(await _api.getJson('/v1/customers/$id'));

  Future<Customer> create(
    CustomerDraft draft, {
    required String idempotencyKey,
    String? ownerId,
  }) async => Customer.fromJson(
    _required(
      await _api.send(
        'POST',
        '/v1/customers',
        body: draft.toJson(ownerId: ownerId),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  Future<Customer> update(String id, CustomerDraft draft, int version) async =>
      Customer.fromJson(
        _required(
          await _api.send(
            'PUT',
            '/v1/customers/$id',
            body: draft.toJson(version: version),
          ),
        ),
      );

  /// Edição com Idempotency-Key (a mesma na fila offline: repetir não conflita consigo mesma).
  Future<Customer> updateKeyed(
    String id,
    CustomerDraft draft,
    int version,
    String idempotencyKey,
  ) async => Customer.fromJson(
    _required(
      await _api.send(
        'PUT',
        '/v1/customers/$id',
        body: draft.toJson(version: version),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  Future<Customer> changeOwner(String id, String ownerId) async =>
      Customer.fromJson(
        _required(
          await _api.send(
            'PUT',
            '/v1/customers/$id/owner',
            body: {'ownerId': ownerId},
          ),
        ),
      );

  Future<Customer> setArchived(String id, {required bool archived}) async =>
      Customer.fromJson(
        _required(
          await _api.send(
            'POST',
            '/v1/customers/$id/${archived ? 'archive' : 'unarchive'}',
          ),
        ),
      );

  Future<int> transfer(String fromMemberId, String toMemberId) async =>
      _required(
            await _api.send(
              'POST',
              '/v1/customers/transfer',
              body: {'fromMemberId': fromMemberId, 'toMemberId': toMemberId},
            ),
          )['moved']
          as int;

  Future<ImportResult> importCsv(
    String csv, {
    required bool dryRun,
    String? idempotencyKey,
  }) async => ImportResult.fromJson(
    await _api.sendText(
      '/v1/customers/import',
      text: csv,
      contentType: 'text/csv',
      query: dryRun ? const {'dryRun': 'true'} : null,
      idempotencyKey: dryRun ? null : idempotencyKey,
    ),
  );

  /// JSON com os dados do titular (LGPD). Só admin, com MFA recente.
  Future<Map<String, dynamic>> export(String id) =>
      _api.getJson('/v1/customers/$id/export');

  Future<void> anonymize(String id) =>
      _api.send('POST', '/v1/customers/$id/anonymize');

  static Map<String, dynamic> _required(Map<String, dynamic>? body) =>
      body ?? (throw const UnexpectedResponse(204));
}
