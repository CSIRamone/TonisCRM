// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commission_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(commissionRepository)
final commissionRepositoryProvider = CommissionRepositoryProvider._();

final class CommissionRepositoryProvider
    extends
        $FunctionalProvider<
          CommissionRepository,
          CommissionRepository,
          CommissionRepository
        >
    with $Provider<CommissionRepository> {
  CommissionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commissionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commissionRepositoryHash();

  @$internal
  @override
  $ProviderElement<CommissionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommissionRepository create(Ref ref) {
    return commissionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommissionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommissionRepository>(value),
    );
  }
}

String _$commissionRepositoryHash() =>
    r'b8851f174620f0882732a7bddbdeafde1e9c4940';

/// O papel não vem em nenhum endpoint de leitura comum: a equipe só responde a admins e as
/// regras só a gerentes e admins. O 403 de cada um diz o papel.

@ProviderFor(commissionViewer)
final commissionViewerProvider = CommissionViewerProvider._();

/// O papel não vem em nenhum endpoint de leitura comum: a equipe só responde a admins e as
/// regras só a gerentes e admins. O 403 de cada um diz o papel.

final class CommissionViewerProvider
    extends
        $FunctionalProvider<
          AsyncValue<CommissionViewer>,
          CommissionViewer,
          FutureOr<CommissionViewer>
        >
    with $FutureModifier<CommissionViewer>, $FutureProvider<CommissionViewer> {
  /// O papel não vem em nenhum endpoint de leitura comum: a equipe só responde a admins e as
  /// regras só a gerentes e admins. O 403 de cada um diz o papel.
  CommissionViewerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commissionViewerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commissionViewerHash();

  @$internal
  @override
  $FutureProviderElement<CommissionViewer> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CommissionViewer> create(Ref ref) {
    return commissionViewer(ref);
  }
}

String _$commissionViewerHash() => r'd6cfb77d2923f03448c1c537d30c3f260271335a';

@ProviderFor(SettingsController)
final settingsControllerProvider = SettingsControllerProvider._();

final class SettingsControllerProvider
    extends $AsyncNotifierProvider<SettingsController, OrgSettings> {
  SettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsControllerHash();

  @$internal
  @override
  SettingsController create() => SettingsController();
}

String _$settingsControllerHash() =>
    r'6555a18c5f35a88ce7b5bf097a7655b7eb0372c5';

abstract class _$SettingsController extends $AsyncNotifier<OrgSettings> {
  FutureOr<OrgSettings> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OrgSettings>, OrgSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrgSettings>, OrgSettings>,
              AsyncValue<OrgSettings>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(CommissionRulesController)
final commissionRulesControllerProvider = CommissionRulesControllerProvider._();

final class CommissionRulesControllerProvider
    extends
        $AsyncNotifierProvider<
          CommissionRulesController,
          List<CommissionRule>
        > {
  CommissionRulesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commissionRulesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commissionRulesControllerHash();

  @$internal
  @override
  CommissionRulesController create() => CommissionRulesController();
}

String _$commissionRulesControllerHash() =>
    r'5a5e20a0b9ab84fc35c8bfc796853d12bc72cdad';

abstract class _$CommissionRulesController
    extends $AsyncNotifier<List<CommissionRule>> {
  FutureOr<List<CommissionRule>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<CommissionRule>>, List<CommissionRule>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CommissionRule>>,
                List<CommissionRule>
              >,
              AsyncValue<List<CommissionRule>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Filtro da lista de comissões (`null` = todas).

@ProviderFor(CommissionFilter)
final commissionFilterProvider = CommissionFilterProvider._();

/// Filtro da lista de comissões (`null` = todas).
final class CommissionFilterProvider
    extends $NotifierProvider<CommissionFilter, CommissionStatus?> {
  /// Filtro da lista de comissões (`null` = todas).
  CommissionFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commissionFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commissionFilterHash();

  @$internal
  @override
  CommissionFilter create() => CommissionFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommissionStatus? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommissionStatus?>(value),
    );
  }
}

String _$commissionFilterHash() => r'8ce7c12ffca654bc8afc7fc4591cd6a625587975';

/// Filtro da lista de comissões (`null` = todas).

abstract class _$CommissionFilter extends $Notifier<CommissionStatus?> {
  CommissionStatus? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<CommissionStatus?, CommissionStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CommissionStatus?, CommissionStatus?>,
              CommissionStatus?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(CommissionsController)
final commissionsControllerProvider = CommissionsControllerProvider._();

final class CommissionsControllerProvider
    extends
        $AsyncNotifierProvider<CommissionsController, List<CommissionEntry>> {
  CommissionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commissionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commissionsControllerHash();

  @$internal
  @override
  CommissionsController create() => CommissionsController();
}

String _$commissionsControllerHash() =>
    r'b08adaacb57106dfe96b31d61a681ea3c6b8acfb';

abstract class _$CommissionsController
    extends $AsyncNotifier<List<CommissionEntry>> {
  FutureOr<List<CommissionEntry>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<CommissionEntry>>, List<CommissionEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CommissionEntry>>,
                List<CommissionEntry>
              >,
              AsyncValue<List<CommissionEntry>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
