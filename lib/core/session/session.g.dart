// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sessão atual; `null` até a iteração de login (identity) preencher.

@ProviderFor(SessionController)
final sessionControllerProvider = SessionControllerProvider._();

/// Sessão atual; `null` até a iteração de login (identity) preencher.
final class SessionControllerProvider
    extends $NotifierProvider<SessionController, Session?> {
  /// Sessão atual; `null` até a iteração de login (identity) preencher.
  SessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionControllerHash();

  @$internal
  @override
  SessionController create() => SessionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Session? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Session?>(value),
    );
  }
}

String _$sessionControllerHash() => r'b69fb3aa7ced279b2e5fd282f28545e133ab3465';

/// Sessão atual; `null` até a iteração de login (identity) preencher.

abstract class _$SessionController extends $Notifier<Session?> {
  Session? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<Session?, Session?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Session?, Session?>,
              Session?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
