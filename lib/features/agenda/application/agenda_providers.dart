import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/auth/me.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../../core/sync/offline_access.dart';
import '../data/agenda_repository.dart';
import '../data/offline_agenda_repository.dart';
import '../domain/agenda_models.dart';

part 'agenda_providers.g.dart';

@Riverpod(keepAlive: true)
AgendaRepository agendaRepository(Ref ref) {
  final api = ref.watch(apiClientProvider);
  final offline = ref.watch(offlineAccessProvider);
  return offline == null
      ? AgendaRepository(api)
      : OfflineAgendaRepository(api, offline);
}

/// Quem está vendo: o check-in é só de quem é o compromisso.
@riverpod
Future<String> agendaViewerId(Ref ref) async =>
    (await ref.watch(meProvider.future)).memberId;

/// Relógio da tela (trocável nos testes).
@Riverpod(keepAlive: true)
DateTime Function() agendaNow(Ref ref) => DateTime.now;

/// Dia mostrado na pauta (meia-noite local).
@riverpod
class AgendaDay extends _$AgendaDay {
  @override
  DateTime build() {
    final now = ref.watch(agendaNowProvider)();
    return DateTime(now.year, now.month, now.day);
  }

  void shift(int days) =>
      state = DateTime(state.year, state.month, state.day + days);

  void today() => ref.invalidateSelf();
}

@riverpod
Future<List<AgendaItem>> agendaDayItems(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  final day = ref.watch(agendaDayProvider);
  return ref
      .watch(agendaRepositoryProvider)
      .range(day, DateTime(day.year, day.month, day.day + 1));
}

@riverpod
Future<List<AgendaItem>> agendaOverdue(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(agendaRepositoryProvider).overdue();
}

@riverpod
Future<AgendaItem> agendaItem(Ref ref, String itemId) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(agendaRepositoryProvider).get(itemId);
}

void refreshAgenda(WidgetRef ref, {String? itemId}) {
  ref.invalidate(agendaDayItemsProvider);
  ref.invalidate(agendaOverdueProvider);
  if (itemId != null) ref.invalidate(agendaItemProvider(itemId));
}

typedef LocationReader = Future<CheckinPosition> Function();

/// Posição pontual, pedida só no toque de "Fazer check-in". Trocável nos testes.
@Riverpod(keepAlive: true)
LocationReader locationReader(Ref ref) => () async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    throw const LocationUnavailable('Ative a localização do aparelho.');
  }
  var permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
  if (permission == LocationPermission.denied ||
      permission == LocationPermission.deniedForever) {
    throw const LocationUnavailable(
      'Sem permissão de localização. Libere nas configurações do aparelho.',
    );
  }
  final p = await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
      timeLimit: Duration(seconds: 20),
    ),
  );
  return (
    latitude: p.latitude,
    longitude: p.longitude,
    accuracy: p.accuracy.round(),
  );
};
