import 'package:tonis_crm/features/customer/data/customer_repository.dart';
import 'package:tonis_crm/features/customer/domain/customer_models.dart';

/// Repositório de clientes em memória. [failNext] faz a próxima escrita lançar.
class FakeCustomerRepository implements CustomerRepository {
  FakeCustomerRepository([List<Customer>? customers])
    : customers = [...?customers];

  List<Customer> customers;
  final List<Object> failNext = [];
  final List<String> calls = [];
  final List<CustomerQuery> queries = [];
  final List<String?> createKeys = [];
  ImportResult Function(String csv, bool dryRun)? onImport;
  int pageSize = 50;

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  static CustomerSummary summary(Customer c) => CustomerSummary(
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

  @override
  Future<CustomerPage> list(CustomerQuery q, {int offset = 0}) async {
    queries.add(q);
    final all = customers
        .where((c) => c.archived == q.archived)
        .where(
          (c) =>
              q.search.isEmpty ||
              c.name.toLowerCase().contains(q.search.toLowerCase()),
        )
        .where((c) => q.tag == null || c.tags.contains(q.tag))
        .toList();
    final page = all.skip(offset).take(pageSize).toList();
    return CustomerPage(
      items: [for (final c in page) summary(c)],
      hasMore: offset + page.length < all.length,
    );
  }

  @override
  Future<List<CustomerTag>> tags() async {
    final counts = <String, int>{};
    for (final c in customers.where((c) => !c.archived)) {
      for (final t in c.tags) {
        counts[t] = (counts[t] ?? 0) + 1;
      }
    }
    return [for (final e in counts.entries) CustomerTag(e.key, e.value)];
  }

  @override
  Future<Customer> get(String id) async =>
      customers.firstWhere((c) => c.customerId == id);

  @override
  Future<Customer> create(
    CustomerDraft draft, {
    required String idempotencyKey,
    String? ownerId,
  }) async {
    calls.add('create ${draft.kind.wire} ${draft.name} ${draft.document}');
    createKeys.add(idempotencyKey);
    _maybeFail();
    final c = customer(
      'c${customers.length + 1}',
      draft.name,
      kind: draft.kind,
      document: draft.document,
      ownerId: ownerId ?? 'me',
      contacts: draft.contacts,
    );
    customers = [...customers, c];
    return c;
  }

  @override
  Future<Customer> updateKeyed(
    String id,
    CustomerDraft draft,
    int version,
    String idempotencyKey,
  ) => update(id, draft, version);

  @override
  Future<Customer> update(String id, CustomerDraft draft, int version) async {
    calls.add('update $id v$version ${draft.name}');
    _maybeFail();
    final old = await get(id);
    final c = old.copyWith(name: draft.name, version: old.version + 1);
    _replace(c);
    return c;
  }

  @override
  Future<Customer> changeOwner(String id, String ownerId) async {
    calls.add('owner $id $ownerId');
    _maybeFail();
    final c = (await get(id)).copyWith(ownerId: ownerId);
    _replace(c);
    return c;
  }

  @override
  Future<Customer> setArchived(String id, {required bool archived}) async {
    calls.add('${archived ? 'archive' : 'unarchive'} $id');
    _maybeFail();
    final c = (await get(id)).copyWith(archived: archived);
    _replace(c);
    return c;
  }

  @override
  Future<int> transfer(String fromMemberId, String toMemberId) async {
    calls.add('transfer $fromMemberId $toMemberId');
    _maybeFail();
    final moved = customers.where((c) => c.ownerId == fromMemberId).length;
    customers = [
      for (final c in customers)
        c.ownerId == fromMemberId ? c.copyWith(ownerId: toMemberId) : c,
    ];
    return moved;
  }

  @override
  Future<ImportResult> importCsv(
    String csv, {
    required bool dryRun,
    String? idempotencyKey,
  }) async {
    calls.add('import dryRun=$dryRun key=${idempotencyKey != null}');
    _maybeFail();
    return onImport!(csv, dryRun);
  }

  @override
  Future<Map<String, dynamic>> export(String id) async {
    calls.add('export $id');
    _maybeFail();
    return {
      'exportedAt': '2026-12-05T10:00:00Z',
      'customer': {'name': (await get(id)).name},
    };
  }

  @override
  Future<void> anonymize(String id) async {
    calls.add('anonymize $id');
    _maybeFail();
    _replace(
      (await get(id)).copyWith(
        name: 'Cliente anonimizado',
        document: null,
        contacts: const [],
        anonymized: true,
        archived: true,
      ),
    );
  }

  void _replace(Customer c) => customers = [
    for (final x in customers) x.customerId == c.customerId ? c : x,
  ];
}

Customer customer(
  String id,
  String name, {
  CustomerKind kind = CustomerKind.company,
  String? document,
  String ownerId = 'me',
  List<String> tags = const [],
  List<CustomerContact> contacts = const [],
  bool archived = false,
  String? city,
}) => Customer(
  customerId: id,
  kind: kind,
  name: name,
  document: document,
  address: CustomerAddress(city: city, state: city == null ? null : 'SP'),
  tags: tags,
  contacts: contacts,
  ownerId: ownerId,
  version: 1,
  createdAt: DateTime.utc(2026, 12, 5),
  updatedAt: DateTime.utc(2026, 12, 5),
  archived: archived,
  anonymized: false,
);
