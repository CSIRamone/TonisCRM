// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_config_refresh.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Relógio do app. Substituível em testes.

@ProviderFor(now)
final nowProvider = NowProvider._();

/// Relógio do app. Substituível em testes.

final class NowProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Relógio do app. Substituível em testes.
  NowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return now(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$nowHash() => r'a18fd0a1c525818279254bbe775974fc6f13cf60';

/// Guarda o momento da última consulta bem-sucedida e reconsulta ao voltar ao app.
///
/// O valor anterior segue disponível durante a nova consulta (sem piscar a tela).

@ProviderFor(ClientConfigRefresher)
final clientConfigRefresherProvider = ClientConfigRefresherProvider._();

/// Guarda o momento da última consulta bem-sucedida e reconsulta ao voltar ao app.
///
/// O valor anterior segue disponível durante a nova consulta (sem piscar a tela).
final class ClientConfigRefresherProvider
    extends $NotifierProvider<ClientConfigRefresher, DateTime?> {
  /// Guarda o momento da última consulta bem-sucedida e reconsulta ao voltar ao app.
  ///
  /// O valor anterior segue disponível durante a nova consulta (sem piscar a tela).
  ClientConfigRefresherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientConfigRefresherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientConfigRefresherHash();

  @$internal
  @override
  ClientConfigRefresher create() => ClientConfigRefresher();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime?>(value),
    );
  }
}

String _$clientConfigRefresherHash() =>
    r'1d7daa9a152ecfa86ec1dc27b10c83d803a992a4';

/// Guarda o momento da última consulta bem-sucedida e reconsulta ao voltar ao app.
///
/// O valor anterior segue disponível durante a nova consulta (sem piscar a tela).

abstract class _$ClientConfigRefresher extends $Notifier<DateTime?> {
  DateTime? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<DateTime?, DateTime?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime?, DateTime?>,
              DateTime?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
