// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Rotas do app. Links de e-mail apontam para estas rotas fixas, sem token. Sem sessão, as
/// rotas protegidas levam a `/login?next=` (só caminhos da allowlist, ver [safeNext]).

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// Rotas do app. Links de e-mail apontam para estas rotas fixas, sem token. Sem sessão, as
/// rotas protegidas levam a `/login?next=` (só caminhos da allowlist, ver [safeNext]).

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Rotas do app. Links de e-mail apontam para estas rotas fixas, sem token. Sem sessão, as
  /// rotas protegidas levam a `/login?next=` (só caminhos da allowlist, ver [safeNext]).
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'3ded2884398f9059a25ce7eb5c67d94b1c1a4a5b';
