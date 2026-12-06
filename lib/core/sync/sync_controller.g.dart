// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Offline ligado (mobile). Desligado no web e em `flutter test`.

@ProviderFor(offlineSupported)
final offlineSupportedProvider = OfflineSupportedProvider._();

/// Offline ligado (mobile). Desligado no web e em `flutter test`.

final class OfflineSupportedProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Offline ligado (mobile). Desligado no web e em `flutter test`.
  OfflineSupportedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'offlineSupportedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$offlineSupportedHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return offlineSupported(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$offlineSupportedHash() => r'809f818f775577a2cbe6aee13a21431a335e40bc';

/// Banco local cifrado; `null` no web ou se não deu para abrir (o app segue só online).

@ProviderFor(localDatabase)
final localDatabaseProvider = LocalDatabaseProvider._();

/// Banco local cifrado; `null` no web ou se não deu para abrir (o app segue só online).

final class LocalDatabaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<LocalDatabase?>,
          LocalDatabase?,
          FutureOr<LocalDatabase?>
        >
    with $FutureModifier<LocalDatabase?>, $FutureProvider<LocalDatabase?> {
  /// Banco local cifrado; `null` no web ou se não deu para abrir (o app segue só online).
  LocalDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localDatabaseHash();

  @$internal
  @override
  $FutureProviderElement<LocalDatabase?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LocalDatabase?> create(Ref ref) {
    return localDatabase(ref);
  }
}

String _$localDatabaseHash() => r'1dd9210ececd0ff56996b50008930283028ddd6f';

/// Relógio do sync (trocável nos testes).

@ProviderFor(syncClock)
final syncClockProvider = SyncClockProvider._();

/// Relógio do sync (trocável nos testes).

final class SyncClockProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Relógio do sync (trocável nos testes).
  SyncClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncClockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncClockHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return syncClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$syncClockHash() => r'c02b1d0a7e2e6d34fcd79235b527cfb9a1f4e513';

/// Para o login sem rede: de quem é a cópia local, se ainda estiver dentro da janela de 72 h.
/// `null`: sem cópia utilizável (o app pede conexão).

@ProviderFor(offlineResume)
final offlineResumeProvider = OfflineResumeProvider._();

/// Para o login sem rede: de quem é a cópia local, se ainda estiver dentro da janela de 72 h.
/// `null`: sem cópia utilizável (o app pede conexão).

final class OfflineResumeProvider
    extends
        $FunctionalProvider<
          Future<String?> Function(),
          Future<String?> Function(),
          Future<String?> Function()
        >
    with $Provider<Future<String?> Function()> {
  /// Para o login sem rede: de quem é a cópia local, se ainda estiver dentro da janela de 72 h.
  /// `null`: sem cópia utilizável (o app pede conexão).
  OfflineResumeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'offlineResumeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$offlineResumeHash();

  @$internal
  @override
  $ProviderElement<Future<String?> Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Future<String?> Function() create(Ref ref) {
    return offlineResume(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Future<String?> Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Future<String?> Function()>(value),
    );
  }
}

String _$offlineResumeHash() => r'47ac415906d88c036f9f6e02d078cafca223b179';

/// Orquestra o sync do app mobile: ao entrar, a cada 2 minutos, ao voltar para o app e logo
/// depois de uma escrita entrar na fila. Também amarra o banco local à pessoa: trocou de
/// pessoa ou saiu da conta, a cópia (e a fila) é apagada.

@ProviderFor(SyncController)
final syncControllerProvider = SyncControllerProvider._();

/// Orquestra o sync do app mobile: ao entrar, a cada 2 minutos, ao voltar para o app e logo
/// depois de uma escrita entrar na fila. Também amarra o banco local à pessoa: trocou de
/// pessoa ou saiu da conta, a cópia (e a fila) é apagada.
final class SyncControllerProvider
    extends $NotifierProvider<SyncController, SyncStatus> {
  /// Orquestra o sync do app mobile: ao entrar, a cada 2 minutos, ao voltar para o app e logo
  /// depois de uma escrita entrar na fila. Também amarra o banco local à pessoa: trocou de
  /// pessoa ou saiu da conta, a cópia (e a fila) é apagada.
  SyncControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncControllerHash();

  @$internal
  @override
  SyncController create() => SyncController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncStatus>(value),
    );
  }
}

String _$syncControllerHash() => r'a211fc3542f51320dd7920bdb3ad88fd5266bede';

/// Orquestra o sync do app mobile: ao entrar, a cada 2 minutos, ao voltar para o app e logo
/// depois de uma escrita entrar na fila. Também amarra o banco local à pessoa: trocou de
/// pessoa ou saiu da conta, a cópia (e a fila) é apagada.

abstract class _$SyncController extends $Notifier<SyncStatus> {
  SyncStatus build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SyncStatus, SyncStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SyncStatus, SyncStatus>,
              SyncStatus,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
