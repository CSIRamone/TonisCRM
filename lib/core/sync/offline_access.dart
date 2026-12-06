import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../local/local_database.dart';
import '../network/api_exception.dart';
import '../session/session.dart';
import 'sync_controller.dart';
import 'sync_engine.dart';

/// O que os repositórios offline precisam: o banco da pessoa, o relógio e onde avisar o sync.
class OfflineAccess {
  OfflineAccess({
    required this.local,
    required this.now,
    required this.memberId,
    required this.onOffline,
    required this.onOnline,
    required this.onQueued,
  });

  final Future<LocalDatabase?> Function() local;
  final DateTime Function() now;
  final String? Function() memberId;
  final void Function() onOffline;
  final void Function() onOnline;
  final Future<void> Function() onQueued;

  /// Banco para leitura offline. Sem cópia ou janela vencida, devolve o problema a mostrar.
  Future<LocalDatabase> readable(NetworkFailure original) async {
    final db = await local();
    if (db == null) throw original;
    final last = await db.lastSyncAt();
    if (last == null) throw original;
    if (now().difference(last) > SyncEngine.offlineWindow) {
      await db.wipeCache();
      throw offlineExpired;
    }
    onOffline();
    return db;
  }

  /// Banco para pôr uma escrita na fila; sem banco, a falha de rede segue.
  Future<LocalDatabase> writable(NetworkFailure original) async {
    final db = await local();
    if (db == null) throw original;
    onOffline();
    return db;
  }

  static const offlineExpired = ApiProblem(
    status: 0,
    code: 'offline-expired',
    title: '',
  );

  /// Ação sobre algo que ainda está só no aparelho (criado offline).
  static const pendingSync = ApiProblem(
    status: 409,
    code: 'pending-sync',
    title: '',
  );

  static bool isLocalOnly(String id) => id.startsWith('pending:');
}

/// `null` no web (sem offline). Os repositórios usam a versão online nesse caso.
final offlineAccessProvider = Provider<OfflineAccess?>((ref) {
  if (kIsWeb || !ref.watch(offlineSupportedProvider)) return null;
  final sync = ref.read(syncControllerProvider.notifier);
  return OfflineAccess(
    local: sync.localFor,
    now: ref.read(syncClockProvider),
    memberId: () => ref.read(sessionControllerProvider)?.memberId,
    onOffline: sync.reportOffline,
    onOnline: sync.reportOnline,
    onQueued: () async {
      await sync.queued();
      // Pode ser só uma oscilação: tenta enviar logo.
      await sync.sync();
    },
  );
});
