// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cliente das rotas de login: sem access token; no web, com cookies e `X-Tonis-Client`.

@ProviderFor(authApiClient)
final authApiClientProvider = AuthApiClientProvider._();

/// Cliente das rotas de login: sem access token; no web, com cookies e `X-Tonis-Client`.

final class AuthApiClientProvider
    extends $FunctionalProvider<ApiClient, ApiClient, ApiClient>
    with $Provider<ApiClient> {
  /// Cliente das rotas de login: sem access token; no web, com cookies e `X-Tonis-Client`.
  AuthApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authApiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authApiClientHash();

  @$internal
  @override
  $ProviderElement<ApiClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiClient create(Ref ref) {
    return authApiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClient>(value),
    );
  }
}

String _$authApiClientHash() => r'09486f0f814a8d226d79ecafc636fd55862d5b3d';

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'4dc0fbc3d538f9e4f2a09b1a777d733fa477d647';

@ProviderFor(refreshTokenStore)
final refreshTokenStoreProvider = RefreshTokenStoreProvider._();

final class RefreshTokenStoreProvider
    extends
        $FunctionalProvider<
          RefreshTokenStore,
          RefreshTokenStore,
          RefreshTokenStore
        >
    with $Provider<RefreshTokenStore> {
  RefreshTokenStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refreshTokenStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refreshTokenStoreHash();

  @$internal
  @override
  $ProviderElement<RefreshTokenStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RefreshTokenStore create(Ref ref) {
    return refreshTokenStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RefreshTokenStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RefreshTokenStore>(value),
    );
  }
}

String _$refreshTokenStoreHash() => r'14ec2668e428b84c05fbfe1cb59c2baf4f4beb4a';

/// Estado do login. A sessão em memória (token de acesso) fica em [SessionController].

@ProviderFor(AuthController)
final authControllerProvider = AuthControllerProvider._();

/// Estado do login. A sessão em memória (token de acesso) fica em [SessionController].
final class AuthControllerProvider
    extends $NotifierProvider<AuthController, AuthStatus> {
  /// Estado do login. A sessão em memória (token de acesso) fica em [SessionController].
  AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthStatus>(value),
    );
  }
}

String _$authControllerHash() => r'472508dc248a4a9f933cc68b46fb62481e57255d';

/// Estado do login. A sessão em memória (token de acesso) fica em [SessionController].

abstract class _$AuthController extends $Notifier<AuthStatus> {
  AuthStatus build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AuthStatus, AuthStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthStatus, AuthStatus>,
              AuthStatus,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
