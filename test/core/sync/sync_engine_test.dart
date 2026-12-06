import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tonis_crm/core/local/local_database.dart';
import 'package:tonis_crm/core/local/local_open_native.dart';
import 'package:tonis_crm/core/network/api_client.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/sync/offline_access.dart';
import 'package:tonis_crm/core/sync/sync_engine.dart';
import 'package:tonis_crm/features/agenda/data/offline_agenda_repository.dart';
import 'package:tonis_crm/features/agenda/domain/agenda_models.dart';
import 'package:tonis_crm/features/customer/data/customer_repository.dart';
import 'package:tonis_crm/features/customer/data/offline_customer_repository.dart';
import 'package:tonis_crm/features/customer/domain/customer_models.dart';

import '../../features/customer/customer_fakes.dart';

http.Response _json(int status, Object body, {String? type}) =>
    http.Response.bytes(
      utf8.encode(jsonEncode(body)),
      status,
      headers: {'content-type': type ?? 'application/json'},
    );

http.Response _problem(int status, String code) => _json(status, {
  'type': 'https://tonis/problems/$code',
  'title': code,
  'status': status,
  'code': code,
}, type: 'application/problem+json');

Map<String, dynamic> _c(String id, String name, {int version = 1}) =>
    jsonDecode(
          jsonEncode(customer(id, name).copyWith(version: version).toJson()),
        )
        as Map<String, dynamic>;

Map<String, dynamic> _item(String id, String title, DateTime at) => {
  'itemId': id,
  'kind': 'VISIT',
  'title': title,
  'ownerId': 'me',
  'startsAt': at.toUtc().toIso8601String(),
  'durationMinutes': 30,
  'status': 'OPEN',
  'version': 1,
};

Map<String, dynamic> _page({
  List<Object> upserts = const [],
  List<String> removals = const [],
  String cursor = 'c1',
  bool hasMore = false,
  bool reset = false,
}) => {
  'upserts': upserts,
  'removals': removals,
  'cursor': cursor,
  'hasMore': hasMore,
  'reset': reset,
};

/// Banco cifrado num arquivo temporário (o SQLite3MultipleCiphers não cifra em memória).
LocalDatabase _tempDb() {
  final dir = Directory.systemTemp.createTempSync('tonis_sync');
  addTearDown(() => dir.delete(recursive: true));
  final key = newLocalKey();
  return LocalDatabase(
    NativeDatabase(
      File('${dir.path}/t.db'),
      setup: (db) => applyCipher(db, key),
    ),
  );
}

/// Servidor falso: rotas por "MÉTODO caminho"; registra o que chegou.
class _Server {
  final routes = <String, http.Response Function(http.Request)>{};
  final requests = <http.Request>[];
  bool offline = false;

  ApiClient client() => ApiClient(
    baseUrl: Uri.parse('http://api.test'),
    httpClient: MockClient((req) async {
      if (offline) throw http.ClientException('sem rede');
      requests.add(req);
      final h = routes['${req.method} ${req.url.path}'];
      if (h == null) return _problem(404, 'not-found');
      return h(req);
    }),
    timeout: const Duration(seconds: 2),
  );

  void feeds({Map<String, dynamic>? customers, Map<String, dynamic>? agenda}) {
    routes['GET /v1/customers/changes'] = (_) =>
        _json(200, customers ?? _page());
    routes['GET /v1/agenda/changes'] = (_) => _json(200, agenda ?? _page());
  }
}

void main() {
  final now = DateTime.utc(2026, 12, 6, 12);
  late LocalDatabase db;
  late _Server server;
  late SyncEngine engine;

  setUp(() {
    db = _tempDb();
    server = _Server();
    engine = SyncEngine(api: server.client(), db: db, now: () => now);
  });
  tearDown(() => db.close());

  OfflineAccess access({DateTime? at}) => OfflineAccess(
    local: () async => db,
    now: () => at ?? now,
    memberId: () => 'me',
    onOffline: () {},
    onOnline: () {},
    onQueued: () async {},
  );

  test(
    'banco local só abre com SQLite3MultipleCiphers e a chave certa',
    () async {
      final dir = await Directory.systemTemp.createTemp('tonis_local');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/t.db');
      final key = newLocalKey();
      final a = LocalDatabase(
        NativeDatabase(file, setup: (d) => applyCipher(d, key)),
      );
      await a.upsertCustomer(_c('c1', 'Construtora Alfa'));
      await a.close();

      // Arquivo cifrado: o nome não aparece em claro.
      final raw = latin1.decode(await file.readAsBytes());
      expect(raw.contains('Construtora Alfa'), isFalse);
      expect(raw.startsWith('SQLite format 3'), isFalse);

      final wrong = LocalDatabase(
        NativeDatabase(file, setup: (d) => applyCipher(d, newLocalKey())),
      );
      await expectLater(
        wrong.customSelect('select 1').get(),
        throwsA(anything),
      );
      await wrong.close();

      final right = LocalDatabase(
        NativeDatabase(file, setup: (d) => applyCipher(d, key)),
      );
      expect((await right.customer('c1'))?['name'], 'Construtora Alfa');
      await right.close();

      expect(
        () => applyCipher(sqlite3.openInMemory(), 'curta'),
        throwsStateError,
      );
    },
  );

  test(
    'pull: carga com reset, alterações, remoções e cursor guardado',
    () async {
      await db.upsertCustomer(_c('velho', 'Sumiu'));
      server.feeds(
        customers: _page(
          upserts: [_c('c1', 'Alfa'), _c('c2', 'Beta')],
          reset: true,
          cursor: 'k1',
        ),
        agenda: _page(
          upserts: [_item('a1', 'Visita', now.add(const Duration(days: 1)))],
          cursor: 'g1',
        ),
      );
      expect(await engine.run(), SyncOutcome.done);
      expect(await db.customer('velho'), isNull);
      expect((await db.customers()).map((c) => c['name']), ['Alfa', 'Beta']);
      expect(await db.cursor('customer'), 'k1');
      expect(await db.agendaItem('a1'), isNotNull);
      expect(await db.lastSyncAt(), now);

      server.feeds(
        customers: _page(
          upserts: [_c('c1', 'Alfa Nova', version: 2)],
          removals: ['c2'],
          cursor: 'k2',
        ),
      );
      expect(await engine.run(), SyncOutcome.done);
      final q = server.requests
          .where((r) => r.url.path == '/v1/customers/changes')
          .last;
      expect(q.url.queryParameters['cursor'], 'k1');
      expect((await db.customers()).map((c) => c['name']), ['Alfa Nova']);
    },
  );

  test(
    'fila: envia com a mesma Idempotency-Key e troca a provisória pela real',
    () async {
      final repo = OfflineCustomerRepository(server.client(), access());
      await db.setLastSyncAt(now);
      server.offline = true;
      final draft = CustomerDraft.of(customer('x', 'Novo Cliente'));
      final local = await repo.create(draft, idempotencyKey: 'k-123');
      expect(local.customerId, 'pending:k-123');
      expect(await db.pendingCount(), 1);
      // Na lista offline, já aparece.
      expect((await db.customers()).single['customerId'], 'pending:k-123');

      // Primeira tentativa cai a rede: a escrita continua na fila.
      expect(await engine.run(), SyncOutcome.offline);
      expect(await db.pendingCount(), 1);

      server.offline = false;
      server.routes['POST /v1/customers'] = (req) {
        expect(req.headers['Idempotency-Key'], 'k-123');
        return _json(201, _c('c9', 'Novo Cliente'));
      };
      server.feeds();
      expect(await engine.run(), SyncOutcome.done);
      expect(await db.pendingCount(), 0);
      expect(await db.customer('pending:k-123'), isNull);
      expect((await db.customer('c9'))?['name'], 'Novo Cliente');
    },
  );

  test('conflito: o servidor vence, a cópia volta e vira aviso', () async {
    await db.upsertCustomer(_c('c1', 'Alfa'));
    await db.setLastSyncAt(now);
    final repo = OfflineCustomerRepository(server.client(), access());
    server.offline = true;
    final edited = await repo.update(
      'c1',
      CustomerDraft.of(customer('c1', 'Alfa Editada')),
      1,
    );
    expect(edited.name, 'Alfa Editada');

    // Um pull enquanto a edição está na fila não pisa nela.
    server.offline = false;
    server.routes['PUT /v1/customers/c1'] = (_) =>
        _problem(409, 'version-conflict');
    server.routes['GET /v1/customers/c1'] = (_) =>
        _json(200, _c('c1', 'Alfa do Servidor', version: 3));
    server.feeds();
    expect(await engine.run(), SyncOutcome.done);

    expect((await db.customer('c1'))?['name'], 'Alfa do Servidor');
    expect(await db.pendingCount(), 0);
    final notices = await db.notices();
    expect(
      notices.single.message,
      startsWith('Edição de Alfa Editada: não foi aplicada.'),
    );
  });

  test('pull não sobrescreve linha com alteração na fila', () async {
    await db.upsertCustomer(_c('c1', 'Local'), pending: true);
    server.feeds(customers: _page(upserts: [_c('c1', 'Servidor')]));
    await db.enqueue(
      OutboxEntry(
        method: 'PUT',
        path: '/v1/customers/c1',
        body: const {},
        idempotencyKey: 'k',
        entity: 'customer',
        entityId: 'c1',
        label: 'Edição',
        createdAt: now,
      ),
    );
    server.offline = true;
    expect(await engine.run(), SyncOutcome.offline);
    expect((await db.customer('c1'))?['name'], 'Local');
  });

  test('5xx repetido: desiste depois do limite, com aviso', () async {
    await db.enqueue(
      OutboxEntry(
        method: 'POST',
        path: '/v1/agenda/a1/done',
        idempotencyKey: 'k',
        entity: 'agenda',
        entityId: 'a1',
        label: 'Conclusão de compromisso',
        createdAt: now,
      ),
    );
    server.routes['POST /v1/agenda/a1/done'] = (_) => _problem(503, 'down');
    for (var i = 0; i < SyncEngine.maxAttempts - 1; i++) {
      expect(await engine.flush(), SyncOutcome.failed);
    }
    expect(await db.pendingCount(), 1);
    server.feeds();
    expect(await engine.run(), SyncOutcome.done);
    expect(await db.pendingCount(), 0);
    expect(await db.notices(), hasLength(1));
  });

  test(
    'janela de 72 h: sem rede depois disso, a cópia some e a fila fica',
    () async {
      await db.upsertCustomer(_c('c1', 'Alfa'));
      await db.upsertCustomer(_c('pending:k', 'Na fila'), pending: true);
      await db.setLastSyncAt(now.subtract(const Duration(hours: 73)));
      server.offline = true;
      final repo = OfflineCustomerRepository(server.client(), access());
      await expectLater(
        repo.list(const CustomerQuery()),
        throwsA(
          isA<ApiProblem>().having((p) => p.code, 'code', 'offline-expired'),
        ),
      );
      expect(await db.customer('c1'), isNull);
      expect(await db.customer('pending:k'), isNotNull);
    },
  );

  test('sem rede dentro da janela: lista e busca da cópia local', () async {
    await db.upsertCustomer(_c('c1', 'Construção Ávila'));
    await db.upsertCustomer(_c('c2', 'Beta'));
    await db.setLastSyncAt(now.subtract(const Duration(hours: 2)));
    server.offline = true;
    final repo = OfflineCustomerRepository(server.client(), access());
    final page = await repo.list(const CustomerQuery(search: 'avila'));
    expect(page.items.map((c) => c.name), ['Construção Ávila']);
    expect((await repo.get('c2')).name, 'Beta');
  });

  test('pauta offline: dia, atrasados e conclusão na fila', () async {
    final today = DateTime(2026, 12, 6, 9);
    await db.upsertAgendaItem(_item('a1', 'Hoje', today));
    await db.upsertAgendaItem(
      _item('a0', 'Ontem', today.subtract(const Duration(days: 1))),
    );
    await db.setLastSyncAt(now);
    server.offline = true;
    final repo = OfflineAgendaRepository(server.client(), access());
    final day = await repo.range(DateTime(2026, 12, 6), DateTime(2026, 12, 7));
    expect(day.map((i) => i.title), ['Hoje']);
    expect((await repo.overdue()).map((i) => i.title), contains('Ontem'));

    final done = await repo.done('a0', 'Pedido fechado');
    expect(done.status, AgendaStatus.done);
    expect(await db.pendingCount(), 1);
    expect(
      (await repo.overdue()).map((i) => i.title),
      isNot(contains('Ontem')),
    );
    // "Este e os seguintes" só com rede.
    await expectLater(
      repo.cancel('a1', following: true),
      throwsA(isA<NetworkFailure>()),
    );
    // Criado offline: só depois de sincronizar.
    final (created, _) = await repo.create(
      AgendaDraft(
        kind: AgendaKind.call,
        title: 'Ligar',
        startsAt: today.add(const Duration(hours: 2)),
        durationMinutes: 15,
      ),
      idempotencyKey: 'k1',
    );
    expect(created.itemId, 'pending:k1');
    await expectLater(
      repo.done(created.itemId, null),
      throwsA(isA<ApiProblem>().having((p) => p.code, 'code', 'pending-sync')),
    );
  });

  test(
    'wipeAll apaga cópia, fila e avisos (troca de pessoa ou saída)',
    () async {
      await db.upsertCustomer(_c('c1', 'Alfa'));
      await db.addNotice('x', now);
      await db.setMeta('owner', 'm1');
      await db.wipeAll();
      expect(await db.customers(), isEmpty);
      expect(await db.notices(), isEmpty);
      expect(await db.metaValue('owner'), isNull);
    },
  );
}
