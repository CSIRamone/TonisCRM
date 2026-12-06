// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dashboardRepository)
final dashboardRepositoryProvider = DashboardRepositoryProvider._();

final class DashboardRepositoryProvider
    extends
        $FunctionalProvider<
          DashboardRepository,
          DashboardRepository,
          DashboardRepository
        >
    with $Provider<DashboardRepository> {
  DashboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<DashboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DashboardRepository create(Ref ref) {
    return dashboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRepository>(value),
    );
  }
}

String _$dashboardRepositoryHash() =>
    r'4b6cdec47cf22ff649cbc79941eabeca3496aeab';

/// Relógio do painel (trocável nos testes).

@ProviderFor(dashboardNow)
final dashboardNowProvider = DashboardNowProvider._();

/// Relógio do painel (trocável nos testes).

final class DashboardNowProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Relógio do painel (trocável nos testes).
  DashboardNowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardNowProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardNowHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return dashboardNow(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$dashboardNowHash() => r'5070f9ecaace5673adcf9ce679f0820ef3d63ecd';

/// Mês mostrado no painel e nas metas.

@ProviderFor(DashboardMonth)
final dashboardMonthProvider = DashboardMonthProvider._();

/// Mês mostrado no painel e nas metas.
final class DashboardMonthProvider
    extends $NotifierProvider<DashboardMonth, Month> {
  /// Mês mostrado no painel e nas metas.
  DashboardMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardMonthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardMonthHash();

  @$internal
  @override
  DashboardMonth create() => DashboardMonth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Month value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Month>(value),
    );
  }
}

String _$dashboardMonthHash() => r'e6835dae7d7e96928bfc5feb3afc8aa3e7623291';

/// Mês mostrado no painel e nas metas.

abstract class _$DashboardMonth extends $Notifier<Month> {
  Month build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<Month, Month>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Month, Month>,
              Month,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(dashboard)
final dashboardProvider = DashboardProvider._();

final class DashboardProvider
    extends
        $FunctionalProvider<
          AsyncValue<Dashboard>,
          Dashboard,
          FutureOr<Dashboard>
        >
    with $FutureModifier<Dashboard>, $FutureProvider<Dashboard> {
  DashboardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardHash();

  @$internal
  @override
  $FutureProviderElement<Dashboard> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Dashboard> create(Ref ref) {
    return dashboard(ref);
  }
}

String _$dashboardHash() => r'c4ace4f89db3842a9623964c9f35574d273bcf90';

@ProviderFor(goals)
final goalsProvider = GoalsProvider._();

final class GoalsProvider
    extends $FunctionalProvider<AsyncValue<Goals>, Goals, FutureOr<Goals>>
    with $FutureModifier<Goals>, $FutureProvider<Goals> {
  GoalsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalsHash();

  @$internal
  @override
  $FutureProviderElement<Goals> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Goals> create(Ref ref) {
    return goals(ref);
  }
}

String _$goalsHash() => r'ad93c4eed6e4ff1c6ae7b52a7bfebf99059d0f16';
