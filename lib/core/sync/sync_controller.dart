import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../auth/auth_controller.dart';
import '../local/local_database.dart';
import '../local/local_open.dart';
import '../network/api_exception.dart';
import '../network/network_providers.dart';
import '../session/session.dart';
import 'sync_engine.dart';

part 'sync_controller.g.dart';

/// Offline ligado (mobile). Desligado no web e em `flutter test`.
@Riverpod(keepAlive: true)
bool offlineSupported(Ref ref) => localOfflineSupported();

/// Banco local cifrado; `null` no web ou se não deu para abrir (o app segue só online).
@Riverpod(keepAlive: true)
Future<LocalDatabase?> localDatabase(Ref ref) async {
  if (kIsWeb || !ref.watch(offlineSupportedProvider)) return null;
  try {
    final executor = await openLocalExecutor();
    if (executor == null) return null;
    final db = LocalDatabase(executor);
    try {
      await db.customSelect('select 1').get();
    } on Object {
      // Ilegível (chave perdida, arquivo corrompido): apaga e começa de novo, uma vez.
      await db.close();
      await destroyLocalDatabase();
      final retry = await openLocalExecutor();
      if (retry == null) return null;
      final fresh = LocalDatabase(retry);
      await fresh.customSelect('select 1').get();
      ref.onDispose(fresh.close);
      return fresh;
    }
    ref.onDispose(db.close);
    return db;
  } on Object {
    return null;
  }
}

/// O banco local da pessoa logada; se a cópia for de outra pessoa, apaga tudo antes.
/// `null` sem banco (web, falha ao abrir) ou sem sessão.
Future<LocalDatabase?> localForSession(Ref ref) async {
  final session = ref.read(sessionControllerProvider);
  final db = await ref.read(localDatabaseProvider.future);
  if (db == null || session == null) return null;
  final owner = await db.metaValue('owner');
  if (owner != session.memberId) {
    await db.wipeAll();
    await db.setMeta('owner', session.memberId);
  }
  return db;
}

/// Relógio do sync (trocável nos testes).
@Riverpod(keepAlive: true)
DateTime Function() syncClock(Ref ref) => DateTime.now;

/// Para o login sem rede: de quem é a cópia local, se ainda estiver dentro da janela de 72 h.
/// `null`: sem cópia utilizável (o app pede conexão).
@Riverpod(keepAlive: true)
Future<String?> Function() offlineResume(Ref ref) => () async {
  final db = await ref.read(localDatabaseProvider.future);
  if (db == null) return null;
  final owner = await db.metaValue('owner');
  final last = await db.lastSyncAt();
  final now = ref.read(syncClockProvider)();
  if (owner == null || last == null) return null;
  if (now.difference(last) > SyncEngine.offlineWindow) return null;
  return owner;
};

final class SyncStatus {
  const SyncStatus({
    this.online = true,
    this.syncing = false,
    this.pending = 0,
    this.notices = 0,
    this.lastSyncAt,
  });

  final bool online;
  final bool syncing;

  /// Escritas na fila, esperando o servidor.
  final int pending;

  /// Avisos do sync (alterações que o servidor recusou).
  final int notices;
  final DateTime? lastSyncAt;

  SyncStatus copyWith({
    bool? online,
    bool? syncing,
    int? pending,
    int? notices,
    DateTime? lastSyncAt,
  }) => SyncStatus(
    online: online ?? this.online,
    syncing: syncing ?? this.syncing,
    pending: pending ?? this.pending,
    notices: notices ?? this.notices,
    lastSyncAt: lastSyncAt ?? this.lastSyncAt,
  );
}

/// Orquestra o sync do app mobile: ao entrar, a cada 2 minutos, ao voltar para o app e logo
/// depois de uma escrita entrar na fila. Também amarra o banco local à pessoa: trocou de
/// pessoa ou saiu da conta, a cópia (e a fila) é apagada.
@Riverpod(keepAlive: true)
class SyncController extends _$SyncController {
  static const interval = Duration(minutes: 2);

  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  Future<void>? _running;

  @override
  SyncStatus build() {
    if (kIsWeb || !ref.watch(offlineSupportedProvider)) {
      return const SyncStatus();
    }
    ref.listen<Session?>(sessionControllerProvider, (prev, next) {
      if (next == null) {
        _stop();
        if (prev != null) unawaited(_wipe());
      } else if (prev?.memberId != next.memberId || prev == null) {
        _start();
      }
    }, fireImmediately: true);
    ref.onDispose(_stop);
    return const SyncStatus();
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(interval, (_) => unawaited(sync()));
    _lifecycle ??= AppLifecycleListener(onResume: () => unawaited(sync()));
    unawaited(sync());
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    _lifecycle?.dispose();
    _lifecycle = null;
  }

  Future<void> _wipe() async {
    final db = await ref.read(localDatabaseProvider.future);
    await db?.wipeAll();
    if (ref.mounted) state = const SyncStatus();
  }

  /// O banco local da pessoa logada (ver [localForSession]).
  Future<LocalDatabase?> localFor() => localForSession(ref);

  /// Uma rodada de sync (chamadas simultâneas compartilham a mesma).
  Future<void> sync() =>
      _running ??= _sync().whenComplete(() => _running = null);

  Future<void> _sync() async {
    final db = await localFor();
    if (db == null) return;
    if (ref.mounted) state = state.copyWith(syncing: true);
    var outcome = SyncOutcome.failed;
    try {
      // Sessão aberta sem rede: primeiro renova o token de verdade.
      if (ref.read(sessionControllerProvider)?.offline ?? false) {
        final ok = await ref.read(authControllerProvider.notifier).refresh();
        if (!ok) {
          outcome = SyncOutcome.offline;
          return;
        }
      }
      outcome = await SyncEngine(
        api: ref.read(apiClientProvider),
        db: db,
        now: ref.read(syncClockProvider),
      ).run();
    } on ApiException {
      outcome = SyncOutcome.failed;
    } finally {
      await _refresh(db, online: outcome != SyncOutcome.offline);
    }
  }

  Future<void> _refresh(LocalDatabase db, {required bool online}) async {
    final pending = await db.pendingCount();
    final notices = (await db.notices()).length;
    final last = await db.lastSyncAt();
    if (!ref.mounted) return;
    state = SyncStatus(
      online: online,
      pending: pending,
      notices: notices,
      lastSyncAt: last,
    );
  }

  /// Uma leitura ou escrita caiu por falta de rede.
  void reportOffline() {
    if (state.online) state = state.copyWith(online: false);
  }

  /// Uma chamada passou: a rede voltou. Se estava offline, sincroniza já.
  void reportOnline() {
    if (!state.online) {
      state = state.copyWith(online: true);
      unawaited(sync());
    }
  }

  /// Uma escrita entrou na fila.
  Future<void> queued() async {
    final db = await localFor();
    if (db == null || !ref.mounted) return;
    state = state.copyWith(pending: await db.pendingCount());
  }

  Future<List<SyncNotice>> notices() async =>
      await (await localFor())?.notices() ?? const [];

  Future<void> clearNotices() async {
    final db = await localFor();
    await db?.clearNotices();
    if (ref.mounted) state = state.copyWith(notices: 0);
  }
}
