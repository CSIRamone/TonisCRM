import '../../../core/network/idempotency_key.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/local/local_database.dart';
import '../../../core/sync/offline_access.dart';
import '../domain/customer_models.dart';
import 'customer_repository.dart';

/// Carteira com uso offline (mobile): lê do servidor e, sem rede, da cópia local cifrada.
/// Cadastrar e editar sem rede entram na fila (Idempotency-Key) e aparecem na hora como
/// "aguardando envio". Ações sensíveis (responsável, arquivar, LGPD, importar) exigem rede.
class OfflineCustomerRepository extends CustomerRepository {
  OfflineCustomerRepository(super.api, this._offline);

  final OfflineAccess _offline;

  @override
  Future<CustomerPage> list(CustomerQuery q, {int offset = 0}) async {
    try {
      final page = await super.list(q, offset: offset);
      _offline.onOnline();
      return page;
    } on NetworkFailure catch (e) {
      final db = await _offline.readable(e);
      // A cópia só tem os ativos.
      if (q.archived) return const CustomerPage(items: [], hasMore: false);
      final rows = await db.customers(
        search: q.search,
        tag: q.tag,
        limit: CustomerRepository.pageSize + 1,
        offset: offset,
      );
      final more = rows.length > CustomerRepository.pageSize;
      return CustomerPage(
        items: [
          for (final r in rows.take(CustomerRepository.pageSize))
            _summary(Customer.fromJson(r)),
        ],
        hasMore: more,
      );
    }
  }

  @override
  Future<List<CustomerTag>> tags() async {
    try {
      final tags = await super.tags();
      _offline.onOnline();
      return tags;
    } on NetworkFailure catch (e) {
      final db = await _offline.readable(e);
      return [for (final (t, n) in await db.customerTags()) CustomerTag(t, n)];
    }
  }

  @override
  Future<Customer> get(String id) async {
    if (OfflineAccess.isLocalOnly(id)) return _local(id, null);
    try {
      final c = await super.get(id);
      _offline.onOnline();
      // Mantém a cópia em dia com o que a pessoa abriu (sem pisar em alteração na fila).
      await (await _offline.local())?.upsertCustomer(
        c.toJson(),
        overwritePending: false,
      );
      return c;
    } on NetworkFailure catch (e) {
      return _local(id, e);
    }
  }

  Future<Customer> _local(String id, NetworkFailure? e) async {
    final db = e == null ? await _offline.local() : await _offline.readable(e);
    final json = await db?.customer(id);
    if (json == null) {
      throw e ??
          const ApiProblem(status: 404, code: 'customer-not-found', title: '');
    }
    return Customer.fromJson(json);
  }

  @override
  Future<Customer> create(
    CustomerDraft draft, {
    required String idempotencyKey,
    String? ownerId,
  }) async {
    try {
      final c = await super.create(
        draft,
        idempotencyKey: idempotencyKey,
        ownerId: ownerId,
      );
      _offline.onOnline();
      return c;
    } on NetworkFailure catch (e) {
      final db = await _offline.writable(e);
      final id = 'pending:$idempotencyKey';
      final now = _offline.now().toUtc().toIso8601String();
      final json = <String, dynamic>{
        ..._jsonOf(draft.toJson()),
        'customerId': id,
        'ownerId': ownerId ?? _offline.memberId() ?? '',
        'version': 0,
        'createdAt': now,
        'updatedAt': now,
        'archived': false,
        'anonymized': false,
      };
      await db.transaction(() async {
        await db.upsertCustomer(json, pending: true);
        await db.enqueue(
          OutboxEntry(
            method: 'POST',
            path: '/v1/customers',
            body: draft.toJson(ownerId: ownerId),
            idempotencyKey: idempotencyKey,
            entity: 'customer',
            entityId: id,
            label: 'Cadastro de ${draft.name}',
            createdAt: _offline.now(),
          ),
        );
      });
      await _offline.onQueued();
      return Customer.fromJson(json);
    }
  }

  @override
  Future<Customer> update(String id, CustomerDraft draft, int version) async {
    if (OfflineAccess.isLocalOnly(id)) throw OfflineAccess.pendingSync;
    final key = newIdempotencyKey();
    try {
      final c = await updateKeyed(id, draft, version, key);
      _offline.onOnline();
      return c;
    } on NetworkFailure catch (e) {
      final db = await _offline.writable(e);
      final current = await db.customer(id);
      if (current == null) rethrow;
      final json = <String, dynamic>{
        ...current,
        ..._jsonOf(draft.toJson()),
        'updatedAt': _offline.now().toUtc().toIso8601String(),
      };
      await db.transaction(() async {
        await db.upsertCustomer(json, pending: true);
        await db.enqueue(
          OutboxEntry(
            method: 'PUT',
            path: '/v1/customers/$id',
            body: draft.toJson(version: version),
            idempotencyKey: key,
            entity: 'customer',
            entityId: id,
            label: 'Edição de ${draft.name}',
            createdAt: _offline.now(),
          ),
        );
      });
      await _offline.onQueued();
      return Customer.fromJson(json);
    }
  }

  /// Converte o corpo do formulário no formato do `GET` (nomes iguais; sem `version`/`ownerId`).
  static Map<String, dynamic> _jsonOf(Map<String, dynamic> body) => Map.of(body)
    ..remove('version')
    ..remove('ownerId');

  static CustomerSummary _summary(Customer c) => CustomerSummary(
    customerId: c.customerId,
    kind: c.kind,
    name: c.name,
    tradeName: c.tradeName,
    document: c.document,
    phone: c.phone,
    city: c.address.city,
    state: c.address.state,
    tags: c.tags,
    ownerId: c.ownerId,
    archived: c.archived,
  );
}
