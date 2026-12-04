// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_config_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(clientPlatform)
final clientPlatformProvider = ClientPlatformProvider._();

final class ClientPlatformProvider
    extends $FunctionalProvider<ClientPlatform, ClientPlatform, ClientPlatform>
    with $Provider<ClientPlatform> {
  ClientPlatformProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientPlatformProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientPlatformHash();

  @$internal
  @override
  $ProviderElement<ClientPlatform> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ClientPlatform create(Ref ref) {
    return clientPlatform(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientPlatform value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientPlatform>(value),
    );
  }
}

String _$clientPlatformHash() => r'baf22cb16fbba10f0cb13447179c4bb001fcf3de';

/// Versão instalada no formato `x.y.z` (sem o número de build).

@ProviderFor(installedAppVersion)
final installedAppVersionProvider = InstalledAppVersionProvider._();

/// Versão instalada no formato `x.y.z` (sem o número de build).

final class InstalledAppVersionProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// Versão instalada no formato `x.y.z` (sem o número de build).
  InstalledAppVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'installedAppVersionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$installedAppVersionHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return installedAppVersion(ref);
  }
}

String _$installedAppVersionHash() =>
    r'7a7a78a80b895f43c1056fb2dbefb9e8547be3f9';

@ProviderFor(clientConfigRepository)
final clientConfigRepositoryProvider = ClientConfigRepositoryProvider._();

final class ClientConfigRepositoryProvider
    extends
        $FunctionalProvider<
          ClientConfigRepository,
          ClientConfigRepository,
          ClientConfigRepository
        >
    with $Provider<ClientConfigRepository> {
  ClientConfigRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientConfigRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientConfigRepositoryHash();

  @$internal
  @override
  $ProviderElement<ClientConfigRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ClientConfigRepository create(Ref ref) {
    return clientConfigRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientConfigRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientConfigRepository>(value),
    );
  }
}

String _$clientConfigRepositoryHash() =>
    r'b22a064f225ab4f45b483a38e255e2282e13060c';

@ProviderFor(clientConfig)
final clientConfigProvider = ClientConfigProvider._();

final class ClientConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<ClientConfig>,
          ClientConfig,
          FutureOr<ClientConfig>
        >
    with $FutureModifier<ClientConfig>, $FutureProvider<ClientConfig> {
  ClientConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientConfigHash();

  @$internal
  @override
  $FutureProviderElement<ClientConfig> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ClientConfig> create(Ref ref) {
    return clientConfig(ref);
  }
}

String _$clientConfigHash() => r'8f060db85cb9ce7d1e12d0b45a7c5055bf391804';
