import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../data/dashboard_repository.dart';
import '../domain/dashboard_models.dart';

part 'dashboard_providers.g.dart';

@Riverpod(keepAlive: true)
DashboardRepository dashboardRepository(Ref ref) =>
    DashboardRepository(ref.watch(apiClientProvider));

/// Relógio do painel (trocável nos testes).
@Riverpod(keepAlive: true)
DateTime Function() dashboardNow(Ref ref) => DateTime.now;

/// Mês mostrado no painel e nas metas.
@riverpod
class DashboardMonth extends _$DashboardMonth {
  @override
  Month build() => Month.of(ref.watch(dashboardNowProvider)());

  void shift(int months) => state = state.shift(months);

  void current() => ref.invalidateSelf();
}

@riverpod
Future<Dashboard> dashboard(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref
      .watch(dashboardRepositoryProvider)
      .dashboard(ref.watch(dashboardMonthProvider));
}

@riverpod
Future<Goals> goals(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref
      .watch(dashboardRepositoryProvider)
      .goals(ref.watch(dashboardMonthProvider));
}
