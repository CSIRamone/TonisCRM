// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(teamRepository)
final teamRepositoryProvider = TeamRepositoryProvider._();

final class TeamRepositoryProvider
    extends $FunctionalProvider<TeamRepository, TeamRepository, TeamRepository>
    with $Provider<TeamRepository> {
  TeamRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'teamRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$teamRepositoryHash();

  @$internal
  @override
  $ProviderElement<TeamRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TeamRepository create(Ref ref) {
    return teamRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TeamRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TeamRepository>(value),
    );
  }
}

String _$teamRepositoryHash() => r'dc3caca644bd709e9396d9026ac6439e1e96f7eb';

/// Equipe da empresa. As ações lançam [ApiException] para a tela mostrar a mensagem;
/// depois de cada sucesso, a lista e as vagas são relidas do servidor.

@ProviderFor(TeamController)
final teamControllerProvider = TeamControllerProvider._();

/// Equipe da empresa. As ações lançam [ApiException] para a tela mostrar a mensagem;
/// depois de cada sucesso, a lista e as vagas são relidas do servidor.
final class TeamControllerProvider
    extends $AsyncNotifierProvider<TeamController, TeamView> {
  /// Equipe da empresa. As ações lançam [ApiException] para a tela mostrar a mensagem;
  /// depois de cada sucesso, a lista e as vagas são relidas do servidor.
  TeamControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'teamControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$teamControllerHash();

  @$internal
  @override
  TeamController create() => TeamController();
}

String _$teamControllerHash() => r'226f52cba52f600c32f709ce8ee61fc688f283e8';

/// Equipe da empresa. As ações lançam [ApiException] para a tela mostrar a mensagem;
/// depois de cada sucesso, a lista e as vagas são relidas do servidor.

abstract class _$TeamController extends $AsyncNotifier<TeamView> {
  FutureOr<TeamView> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TeamView>, TeamView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TeamView>, TeamView>,
              AsyncValue<TeamView>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
