import '../../../core/local/local_database.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/sync/offline_access.dart';
import '../domain/agenda_models.dart';
import 'agenda_repository.dart';

/// Pauta com uso offline (mobile): sem rede, lê da cópia local cifrada (90 dias para trás e
/// para frente) e põe as escritas na fila. Check-in exige rede (a posição vale na hora).
class OfflineAgendaRepository extends AgendaRepository {
  OfflineAgendaRepository(super.api, this._offline);

  final OfflineAccess _offline;

  @override
  Future<List<AgendaItem>> range(DateTime from, DateTime to) async {
    try {
      final items = await super.range(from, to);
      _offline.onOnline();
      return items;
    } on NetworkFailure catch (e) {
      final db = await _offline.readable(e);
      return _items(await db.agendaRange(from, to));
    }
  }

  @override
  Future<List<AgendaItem>> overdue() async {
    try {
      final items = await super.overdue();
      _offline.onOnline();
      return items;
    } on NetworkFailure catch (e) {
      final db = await _offline.readable(e);
      final now = _offline.now();
      return _items(
        await db.agendaRange(
          now.subtract(const Duration(days: 90)),
          now,
          status: 'OPEN',
        ),
      );
    }
  }

  @override
  Future<AgendaItem> get(String id) async {
    if (OfflineAccess.isLocalOnly(id)) return _local(id, null);
    try {
      final item = await super.get(id);
      _offline.onOnline();
      await (await _offline.local())?.upsertAgendaItem(
        item.toJson(),
        overwritePending: false,
      );
      return item;
    } on NetworkFailure catch (e) {
      return _local(id, e);
    }
  }

  @override
  Future<(AgendaItem, int)> create(
    AgendaDraft draft, {
    required String idempotencyKey,
  }) async {
    try {
      final r = await super.create(draft, idempotencyKey: idempotencyKey);
      _offline.onOnline();
      return r;
    } on NetworkFailure catch (e) {
      final db = await _offline.writable(e);
      final id = 'pending:$idempotencyKey';
      final json = <String, dynamic>{
        'itemId': id,
        'kind': draft.kind.wire,
        'title': draft.title,
        'notes': draft.notes,
        'customerId': draft.customerId,
        'opportunityId': draft.opportunityId,
        'ownerId': _offline.memberId() ?? '',
        'startsAt': draft.startsAt.toUtc().toIso8601String(),
        'durationMinutes': draft.durationMinutes,
        'remindMinutes': draft.remindMinutes,
        'status': 'OPEN',
        'version': 0,
      };
      await _queue(
        db,
        json,
        OutboxEntry(
          method: 'POST',
          path: '/v1/agenda',
          body: draft.toJson(),
          idempotencyKey: idempotencyKey,
          entity: 'agenda',
          entityId: id,
          label: 'Compromisso "${draft.title}"',
          createdAt: _offline.now(),
        ),
      );
      // Recorrência: as demais ocorrências aparecem quando o servidor criar.
      return (AgendaItem.fromJson(json), 1);
    }
  }

  @override
  Future<AgendaItem> update(
    String id,
    AgendaDraft draft,
    int version, {
    String? idempotencyKey,
  }) {
    final key = idempotencyKey ?? newIdempotencyKey();
    return _write(
      id,
      online: () => super.update(id, draft, version, idempotencyKey: key),
      change: (j) => {
        ...j,
        'kind': draft.kind.wire,
        'title': draft.title,
        'notes': draft.notes,
        'customerId': draft.customerId,
        'opportunityId': draft.opportunityId,
        'startsAt': draft.startsAt.toUtc().toIso8601String(),
        'durationMinutes': draft.durationMinutes,
        'remindMinutes': draft.remindMinutes,
      },
      method: 'PUT',
      path: '/v1/agenda/$id',
      body: draft.toJson(version: version),
      key: key,
      label: 'Edição de "${draft.title}"',
    );
  }

  @override
  Future<AgendaItem> done(
    String id,
    String? outcome, {
    String? idempotencyKey,
  }) {
    final key = idempotencyKey ?? newIdempotencyKey();
    return _write(
      id,
      online: () => super.done(id, outcome, idempotencyKey: key),
      change: (j) => {
        ...j,
        'status': 'DONE',
        'outcome': outcome,
        'doneAt': _offline.now().toUtc().toIso8601String(),
      },
      method: 'POST',
      path: '/v1/agenda/$id/done',
      body: {'outcome': ?outcome},
      key: key,
      label: 'Conclusão de compromisso',
    );
  }

  @override
  Future<AgendaItem> reopen(String id, {String? idempotencyKey}) {
    final key = idempotencyKey ?? newIdempotencyKey();
    return _write(
      id,
      online: () => super.reopen(id, idempotencyKey: key),
      change: (j) => {...j, 'status': 'OPEN', 'outcome': null, 'doneAt': null},
      method: 'POST',
      path: '/v1/agenda/$id/reopen',
      body: null,
      key: key,
      label: 'Reabertura de compromisso',
    );
  }

  @override
  Future<int> cancel(
    String id, {
    bool following = false,
    String? idempotencyKey,
  }) async {
    if (OfflineAccess.isLocalOnly(id)) throw OfflineAccess.pendingSync;
    final key = idempotencyKey ?? newIdempotencyKey();
    try {
      final n = await super.cancel(
        id,
        following: following,
        idempotencyKey: key,
      );
      _offline.onOnline();
      return n;
    } on NetworkFailure catch (e) {
      // "Este e os seguintes" mexe em vários: só com rede.
      if (following) rethrow;
      await _writeOffline(
        e,
        id,
        change: (j) => {...j, 'status': 'CANCELED'},
        method: 'POST',
        path: '/v1/agenda/$id/cancel',
        body: AgendaRepository.cancelBody(following: false),
        key: key,
        label: 'Cancelamento de compromisso',
      );
      return 1;
    }
  }

  @override
  Future<AgendaItem> checkin(String id, CheckinPosition p) {
    if (OfflineAccess.isLocalOnly(id)) throw OfflineAccess.pendingSync;
    return super.checkin(id, p);
  }

  Future<AgendaItem> _write(
    String id, {
    required Future<AgendaItem> Function() online,
    required Map<String, dynamic> Function(Map<String, dynamic>) change,
    required String method,
    required String path,
    required Map<String, dynamic>? body,
    required String key,
    required String label,
  }) async {
    if (OfflineAccess.isLocalOnly(id)) throw OfflineAccess.pendingSync;
    try {
      final item = await online();
      _offline.onOnline();
      return item;
    } on NetworkFailure catch (e) {
      return AgendaItem.fromJson(
        await _writeOffline(
          e,
          id,
          change: change,
          method: method,
          path: path,
          body: body,
          key: key,
          label: label,
        ),
      );
    }
  }

  Future<Map<String, dynamic>> _writeOffline(
    NetworkFailure e,
    String id, {
    required Map<String, dynamic> Function(Map<String, dynamic>) change,
    required String method,
    required String path,
    required Map<String, dynamic>? body,
    required String key,
    required String label,
  }) async {
    final db = await _offline.writable(e);
    final current = await db.agendaItem(id);
    if (current == null) throw e;
    final json = change(current);
    await _queue(
      db,
      json,
      OutboxEntry(
        method: method,
        path: path,
        body: body,
        idempotencyKey: key,
        entity: 'agenda',
        entityId: id,
        label: label,
        createdAt: _offline.now(),
      ),
    );
    return json;
  }

  Future<void> _queue(
    LocalDatabase db,
    Map<String, dynamic> json,
    OutboxEntry entry,
  ) async {
    await db.transaction(() async {
      await db.upsertAgendaItem(json, pending: true);
      await db.enqueue(entry);
    });
    await _offline.onQueued();
  }

  Future<AgendaItem> _local(String id, NetworkFailure? e) async {
    final db = e == null ? await _offline.local() : await _offline.readable(e);
    final json = await db?.agendaItem(id);
    if (json == null) {
      throw e ??
          const ApiProblem(
            status: 404,
            code: 'agenda-item-not-found',
            title: '',
          );
    }
    return AgendaItem.fromJson(json);
  }

  static List<AgendaItem> _items(List<Map<String, dynamic>> rows) => [
    for (final r in rows) AgendaItem.fromJson(r),
  ];
}
