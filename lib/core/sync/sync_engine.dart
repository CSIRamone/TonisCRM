import '../local/local_database.dart';
import '../network/api_client.dart';
import '../network/api_exception.dart';
import '../network/problem_messages.dart';

/// Resultado de uma rodada de sync.
enum SyncOutcome {
  /// Fila enviada e cópia atualizada.
  done,

  /// Sem conexão: fica para a próxima.
  offline,

  /// Servidor recusou a sessão (401): o login resolve.
  unauthenticated,

  /// Servidor indisponível ou resposta fora do contrato: tenta de novo depois.
  failed,
}

/// Uma rodada: primeiro a fila (na ordem, com a mesma Idempotency-Key), depois os feeds de
/// mudanças. Conflito ou recusa do servidor: o servidor vence, a alteração local é desfeita e
/// vira aviso para a pessoa.
class SyncEngine {
  SyncEngine({required this.api, required this.db, required this.now});

  final ApiClient api;
  final LocalDatabase db;
  final DateTime Function() now;

  /// Janela offline decidida: sem sincronizar por mais que isso, a cópia é apagada.
  static const offlineWindow = Duration(hours: 72);
  static const agendaPast = Duration(days: 90);
  static const agendaFuture = Duration(days: 90);

  /// Falhas temporárias seguidas antes de desistir de uma escrita (com aviso).
  static const maxAttempts = 8;

  static const _feeds = [
    ('customer', '/v1/customers/changes'),
    ('agenda', '/v1/agenda/changes'),
  ];

  Future<SyncOutcome> run() async {
    try {
      final flushed = await flush();
      if (flushed != SyncOutcome.done) return flushed;
      for (final (entity, path) in _feeds) {
        await _pull(entity, path);
      }
      final t = now();
      await db.pruneAgenda(t.subtract(agendaPast), t.add(agendaFuture));
      await db.setLastSyncAt(t);
      return SyncOutcome.done;
    } on NetworkFailure {
      return SyncOutcome.offline;
    } on ApiProblem catch (p) {
      return p.status == 401 ? SyncOutcome.unauthenticated : SyncOutcome.failed;
    } on UnexpectedResponse {
      return SyncOutcome.failed;
    }
  }

  /// Envia a fila. Para no primeiro problema de rede ou do servidor (5xx).
  Future<SyncOutcome> flush() async {
    for (final e in await db.outbox()) {
      try {
        final res = await api.send(
          e.method,
          e.path,
          body: e.body,
          idempotencyKey: e.idempotencyKey,
        );
        await db.transaction(() async {
          await _applyResponse(e, res);
          await db.dequeue(e.seq);
        });
      } on NetworkFailure {
        return SyncOutcome.offline;
      } on ApiProblem catch (p) {
        if (p.status == 401) return SyncOutcome.unauthenticated;
        if (p.status >= 500 || p.status == 429) {
          if (await _giveUp(e, p)) continue;
          return SyncOutcome.failed;
        }
        // Recusa definitiva (conflito de versão, regra, acesso): o servidor vence.
        await _revert(e);
        await db.transaction(() async {
          await db.dequeue(e.seq);
          await db.addNotice(
            '${e.label}: não foi aplicada. ${problemMessage(p)}',
            now(),
          );
        });
      } on UnexpectedResponse catch (_) {
        if (await _giveUp(e, null)) continue;
        return SyncOutcome.failed;
      }
    }
    await db.settlePending();
    return SyncOutcome.done;
  }

  Future<bool> _giveUp(OutboxEntry e, ApiProblem? p) async {
    if (e.attempts + 1 < maxAttempts) {
      await db.bumpAttempts(e.seq);
      return false;
    }
    await _revert(e);
    await db.transaction(() async {
      await db.dequeue(e.seq);
      await db.addNotice(
        '${e.label}: não foi aplicada depois de várias tentativas. Faça de novo.',
        now(),
      );
    });
    return true;
  }

  Future<void> _applyResponse(OutboxEntry e, Map<String, dynamic>? res) async {
    if (e.entityId.startsWith('pending:')) {
      e.entity == 'customer'
          ? await db.deleteCustomer(e.entityId)
          : await db.deleteAgendaItem(e.entityId);
    }
    if (res == null) return;
    if (res['customerId'] is String) {
      await db.upsertCustomer(res);
    } else if (res['itemId'] is String) {
      await db.upsertAgendaItem(res);
    } else if (res['item'] is Map<String, dynamic>) {
      await db.upsertAgendaItem(res['item'] as Map<String, dynamic>);
    }
  }

  /// Desfaz a alteração local: provisória some; as outras voltam ao que o servidor tem.
  /// Sem rede aqui, a escrita fica na fila e o desfazer acontece na próxima rodada.
  Future<void> _revert(OutboxEntry e) async {
    final isCustomer = e.entity == 'customer';
    if (e.entityId.startsWith('pending:')) {
      isCustomer
          ? await db.deleteCustomer(e.entityId)
          : await db.deleteAgendaItem(e.entityId);
      return;
    }
    try {
      final fresh = await api.getJson(
        isCustomer ? '/v1/customers/${e.entityId}' : '/v1/agenda/${e.entityId}',
      );
      isCustomer
          ? await db.upsertCustomer(fresh)
          : await db.upsertAgendaItem(fresh);
    } on ApiProblem catch (p) {
      if (p.status == 404 || p.status == 403) {
        isCustomer
            ? await db.deleteCustomer(e.entityId)
            : await db.deleteAgendaItem(e.entityId);
      } else {
        rethrow;
      }
    }
  }

  Future<void> _pull(String entity, String path) async {
    var cursor = await db.cursor(entity);
    for (var i = 0; i < 1000; i++) {
      final page = await api.getJson(path, query: {'cursor': ?cursor});
      final next = page['cursor'] as String;
      await db.transaction(() async {
        if (page['reset'] == true) await db.wipeEntity(entity);
        for (final u in page['upserts'] as List) {
          final json = u as Map<String, dynamic>;
          entity == 'customer'
              ? await db.upsertCustomer(json, overwritePending: false)
              : await db.upsertAgendaItem(json, overwritePending: false);
        }
        for (final r in page['removals'] as List) {
          entity == 'customer'
              ? await db.deleteCustomer(r as String)
              : await db.deleteAgendaItem(r as String);
        }
        await db.setCursor(entity, next, now());
      });
      cursor = next;
      if (page['hasMore'] != true) return;
    }
  }
}
