import 'dart:convert';

import 'package:drift/drift.dart';

/// Banco local do app mobile (C6): cópia da carteira e da pauta para uso offline, fila de
/// escritas e avisos do sync. Cifrado (SQLite3MultipleCiphers; ver `local_open_native.dart`).
///
/// Drift sem geração de código: o `drift_dev` que acompanha o sqlite3 com cifra não resolve
/// no Flutter atual, então o esquema e as consultas são SQL direto, pelo próprio Drift.
class LocalDatabase extends GeneratedDatabase {
  LocalDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  Iterable<TableInfo<Table, Object?>> get allTables => const [];

  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => const [];

  static const _schema = [
    // Cópia dos clientes (JSON do `GET /v1/customers/{id}`). `pending`: alteração local na fila.
    '''create table customers (
         id text primary key, name_key text not null, owner_id text not null, tags text not null,
         json text not null, pending integer not null default 0)''',
    '''create table agenda_items (
         id text primary key, starts_at integer not null, owner_id text not null, status text not null,
         json text not null, pending integer not null default 0)''',
    'create index agenda_items_start on agenda_items (starts_at)',
    'create table sync_state (entity text primary key, cursor text, synced_at integer)',
    'create table meta (k text primary key, v text not null)',
    // Fila de escritas: repetidas com a mesma Idempotency-Key até o servidor responder.
    '''create table outbox (
         seq integer primary key autoincrement, method text not null, path text not null, body text,
         idem_key text not null, entity text not null, entity_id text not null, label text not null,
         created_at integer not null, attempts integer not null default 0)''',
    // Avisos para a pessoa ("servidor vence"): o que não foi aplicado e por quê.
    'create table notices (id integer primary key autoincrement, message text not null, created_at integer not null)',
  ];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      for (final ddl in _schema) {
        await customStatement(ddl);
      }
    },
  );

  // --- dono e janela ------------------------------------------------------------------------

  Future<String?> metaValue(String k) async {
    final r = await customSelect(
      'select v from meta where k = ?',
      variables: [Variable.withString(k)],
    ).getSingleOrNull();
    return r?.read<String>('v');
  }

  Future<void> setMeta(String k, String v) => customStatement(
    'insert into meta (k, v) values (?, ?) on conflict (k) do update set v = excluded.v',
    [k, v],
  );

  /// Apaga tudo (outra pessoa entrou, saiu da conta ou perdeu o acesso).
  Future<void> wipeAll() => transaction(() async {
    for (final t in [
      'customers',
      'agenda_items',
      'sync_state',
      'meta',
      'outbox',
      'notices',
    ]) {
      await customStatement('delete from $t');
    }
  });

  /// Apaga a cópia (janela offline vencida). A fila e os avisos ficam: são trabalho da pessoa.
  Future<void> wipeCache() => transaction(() async {
    await customStatement('delete from customers where pending = 0');
    await customStatement('delete from agenda_items where pending = 0');
    await customStatement('delete from sync_state');
    await customStatement("delete from meta where k = 'last_sync_at'");
  });

  Future<DateTime?> lastSyncAt() async {
    final v = await metaValue('last_sync_at');
    return v == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(int.parse(v), isUtc: true);
  }

  Future<void> setLastSyncAt(DateTime at) =>
      setMeta('last_sync_at', '${at.toUtc().millisecondsSinceEpoch}');

  // --- cursores -------------------------------------------------------------------------------

  Future<String?> cursor(String entity) async {
    final r = await customSelect(
      'select cursor from sync_state where entity = ?',
      variables: [Variable.withString(entity)],
    ).getSingleOrNull();
    return r?.readNullable<String>('cursor');
  }

  Future<void> setCursor(String entity, String cursor, DateTime at) =>
      customStatement(
        '''insert into sync_state (entity, cursor, synced_at) values (?, ?, ?)
           on conflict (entity) do update set cursor = excluded.cursor, synced_at = excluded.synced_at''',
        [entity, cursor, at.toUtc().millisecondsSinceEpoch],
      );

  /// Carga completa de uma entidade: apaga a cópia (mantém o que está na fila).
  Future<void> wipeEntity(String entity) => customStatement(
    entity == 'customer'
        ? 'delete from customers where pending = 0'
        : 'delete from agenda_items where pending = 0',
  );

  /// Fila vazia para a linha: ela volta a acompanhar o servidor. Provisórias sem envio somem.
  Future<void> settlePending() => transaction(() async {
    for (final t in ['customers', 'agenda_items']) {
      await customStatement(
        "delete from $t where id like 'pending:%' and id not in (select entity_id from outbox)",
      );
      await customStatement(
        'update $t set pending = 0 where pending = 1 and id not in (select entity_id from outbox)',
      );
    }
  });

  // --- clientes -------------------------------------------------------------------------------

  Future<void> upsertCustomer(
    Map<String, dynamic> json, {
    bool pending = false,
    bool overwritePending = true,
  }) => customStatement(
    '''insert into customers (id, name_key, owner_id, tags, json, pending) values (?, ?, ?, ?, ?, ?)
       on conflict (id) do update set name_key = excluded.name_key, owner_id = excluded.owner_id,
         tags = excluded.tags, json = excluded.json, pending = excluded.pending
       ${overwritePending ? '' : 'where customers.pending = 0'}''',
    [
      json['customerId'] as String,
      foldText(json['name'] as String? ?? ''),
      json['ownerId'] as String? ?? '',
      jsonEncode([
        for (final t in (json['tags'] as List? ?? const [])) '$t'.toLowerCase(),
      ]),
      jsonEncode(json),
      pending ? 1 : 0,
    ],
  );

  Future<void> deleteCustomer(String id) =>
      customStatement('delete from customers where id = ?', [id]);

  Future<Map<String, dynamic>?> customer(String id) async {
    final r = await customSelect(
      'select json from customers where id = ?',
      variables: [Variable.withString(id)],
    ).getSingleOrNull();
    return r == null ? null : _decode(r.read<String>('json'));
  }

  /// Lista local (por nome), com busca sem acento e etiqueta.
  Future<List<Map<String, dynamic>>> customers({
    String search = '',
    String? tag,
    int limit = 50,
    int offset = 0,
  }) async {
    final s = foldText(search.trim());
    final rows = await customSelect(
      '''select json from customers
          where (? = '' or name_key like ? escape '\\')
            and (? is null or exists (select 1 from json_each(customers.tags) where value = ?))
          order by name_key, id limit ? offset ?''',
      variables: [
        Variable.withString(s),
        Variable.withString('%${_likeEscape(s)}%'),
        Variable<String>(tag?.toLowerCase()),
        Variable<String>(tag?.toLowerCase()),
        Variable.withInt(limit),
        Variable.withInt(offset),
      ],
    ).get();
    return [for (final r in rows) _decode(r.read<String>('json'))];
  }

  Future<List<(String, int)>> customerTags() async {
    final rows = await customSelect(
      '''select value as tag, count(*) as n from customers, json_each(customers.tags)
          group by value order by n desc, value''',
    ).get();
    return [for (final r in rows) (r.read<String>('tag'), r.read<int>('n'))];
  }

  // --- pauta ----------------------------------------------------------------------------------

  Future<void> upsertAgendaItem(
    Map<String, dynamic> json, {
    bool pending = false,
    bool overwritePending = true,
  }) => customStatement(
    '''insert into agenda_items (id, starts_at, owner_id, status, json, pending) values (?, ?, ?, ?, ?, ?)
       on conflict (id) do update set starts_at = excluded.starts_at, owner_id = excluded.owner_id,
         status = excluded.status, json = excluded.json, pending = excluded.pending
       ${overwritePending ? '' : 'where agenda_items.pending = 0'}''',
    [
      json['itemId'] as String,
      DateTime.parse(json['startsAt'] as String).millisecondsSinceEpoch,
      json['ownerId'] as String? ?? '',
      json['status'] as String? ?? 'OPEN',
      jsonEncode(json),
      pending ? 1 : 0,
    ],
  );

  Future<void> deleteAgendaItem(String id) =>
      customStatement('delete from agenda_items where id = ?', [id]);

  Future<Map<String, dynamic>?> agendaItem(String id) async {
    final r = await customSelect(
      'select json from agenda_items where id = ?',
      variables: [Variable.withString(id)],
    ).getSingleOrNull();
    return r == null ? null : _decode(r.read<String>('json'));
  }

  Future<List<Map<String, dynamic>>> agendaRange(
    DateTime from,
    DateTime to, {
    String? status,
  }) async {
    final rows = await customSelect(
      '''select json from agenda_items
          where starts_at >= ? and starts_at < ? and (? is null or status = ?)
          order by starts_at, id''',
      variables: [
        Variable.withInt(from.millisecondsSinceEpoch),
        Variable.withInt(to.millisecondsSinceEpoch),
        Variable<String>(status),
        Variable<String>(status),
      ],
    ).get();
    return [for (final r in rows) _decode(r.read<String>('json'))];
  }

  /// Tira da cópia o que saiu da janela offline (sem alteração pendente).
  Future<void> pruneAgenda(DateTime from, DateTime to) => customStatement(
    'delete from agenda_items where pending = 0 and (starts_at < ? or starts_at >= ?)',
    [from.millisecondsSinceEpoch, to.millisecondsSinceEpoch],
  );

  // --- fila -----------------------------------------------------------------------------------

  Future<void> enqueue(OutboxEntry e) => customStatement(
    '''insert into outbox (method, path, body, idem_key, entity, entity_id, label, created_at)
       values (?, ?, ?, ?, ?, ?, ?, ?)''',
    [
      e.method,
      e.path,
      e.body == null ? null : jsonEncode(e.body),
      e.idempotencyKey,
      e.entity,
      e.entityId,
      e.label,
      e.createdAt.toUtc().millisecondsSinceEpoch,
    ],
  );

  Future<List<OutboxEntry>> outbox() async {
    final rows = await customSelect('select * from outbox order by seq').get();
    return [
      for (final r in rows)
        OutboxEntry(
          seq: r.read<int>('seq'),
          method: r.read<String>('method'),
          path: r.read<String>('path'),
          body: r.readNullable<String>('body') == null
              ? null
              : _decode(r.read<String>('body')),
          idempotencyKey: r.read<String>('idem_key'),
          entity: r.read<String>('entity'),
          entityId: r.read<String>('entity_id'),
          label: r.read<String>('label'),
          createdAt: DateTime.fromMillisecondsSinceEpoch(
            r.read<int>('created_at'),
            isUtc: true,
          ),
          attempts: r.read<int>('attempts'),
        ),
    ];
  }

  Future<int> pendingCount() async => (await customSelect(
    'select count(*) as n from outbox',
  ).getSingle()).read<int>('n');

  Future<bool> hasPending(String entityId) async =>
      (await customSelect(
        'select count(*) as n from outbox where entity_id = ?',
        variables: [Variable.withString(entityId)],
      ).getSingle()).read<int>('n') >
      0;

  Future<void> dequeue(int seq) =>
      customStatement('delete from outbox where seq = ?', [seq]);

  Future<void> bumpAttempts(int seq) => customStatement(
    'update outbox set attempts = attempts + 1 where seq = ?',
    [seq],
  );

  // --- avisos ---------------------------------------------------------------------------------

  Future<void> addNotice(String message, DateTime at) => customStatement(
    'insert into notices (message, created_at) values (?, ?)',
    [message, at.toUtc().millisecondsSinceEpoch],
  );

  Future<List<SyncNotice>> notices() async {
    final rows = await customSelect(
      'select * from notices order by id desc',
    ).get();
    return [
      for (final r in rows)
        SyncNotice(
          id: r.read<int>('id'),
          message: r.read<String>('message'),
          createdAt: DateTime.fromMillisecondsSinceEpoch(
            r.read<int>('created_at'),
            isUtc: true,
          ),
        ),
    ];
  }

  Future<void> clearNotices() => customStatement('delete from notices');

  static Map<String, dynamic> _decode(String s) =>
      jsonDecode(s) as Map<String, dynamic>;

  static String _likeEscape(String s) =>
      s.replaceAll('\\', '\\\\').replaceAll('%', '\\%').replaceAll('_', '\\_');
}

/// Escrita na fila. [body] já no formato da API; [label] é o texto do aviso, se falhar.
final class OutboxEntry {
  const OutboxEntry({
    this.seq = 0,
    required this.method,
    required this.path,
    this.body,
    required this.idempotencyKey,
    required this.entity,
    required this.entityId,
    required this.label,
    required this.createdAt,
    this.attempts = 0,
  });

  final int seq;
  final String method;
  final String path;
  final Map<String, dynamic>? body;
  final String idempotencyKey;

  /// `customer` ou `agenda`.
  final String entity;
  final String entityId;
  final String label;
  final DateTime createdAt;
  final int attempts;
}

final class SyncNotice {
  const SyncNotice({
    required this.id,
    required this.message,
    required this.createdAt,
  });

  final int id;
  final String message;
  final DateTime createdAt;
}

/// Texto de busca: minúsculas e sem acento (como o `search_key` do servidor).
String foldText(String s) {
  const from = 'áàâãäéèêëíìîïóòôõöúùûüçñ';
  const to = 'aaaaaeeeeiiiiooooouuuucn';
  final lower = s.toLowerCase();
  final out = StringBuffer();
  for (final ch in lower.split('')) {
    final i = from.indexOf(ch);
    out.write(i < 0 ? ch : to[i]);
  }
  return out.toString();
}
