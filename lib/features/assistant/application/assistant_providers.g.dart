// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(assistantRepository)
final assistantRepositoryProvider = AssistantRepositoryProvider._();

final class AssistantRepositoryProvider
    extends
        $FunctionalProvider<
          AssistantRepository,
          AssistantRepository,
          AssistantRepository
        >
    with $Provider<AssistantRepository> {
  AssistantRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantRepositoryHash();

  @$internal
  @override
  $ProviderElement<AssistantRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AssistantRepository create(Ref ref) {
    return assistantRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssistantRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssistantRepository>(value),
    );
  }
}

String _$assistantRepositoryHash() =>
    r'caf4d102ad9f9b99ca0ac15a958d08b8c151eb96';

@ProviderFor(anthropicDirectClient)
final anthropicDirectClientProvider = AnthropicDirectClientProvider._();

final class AnthropicDirectClientProvider
    extends
        $FunctionalProvider<
          AnthropicDirectClient,
          AnthropicDirectClient,
          AnthropicDirectClient
        >
    with $Provider<AnthropicDirectClient> {
  AnthropicDirectClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'anthropicDirectClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$anthropicDirectClientHash();

  @$internal
  @override
  $ProviderElement<AnthropicDirectClient> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AnthropicDirectClient create(Ref ref) {
    return anthropicDirectClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AnthropicDirectClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AnthropicDirectClient>(value),
    );
  }
}

String _$anthropicDirectClientHash() =>
    r'600b03a9bfaffbfe4e3abd9ae4b3b56e9578b3d7';

/// Web e `flutter test`: só memória. Mobile: Keychain/Keystore.

@ProviderFor(byokKeyStore)
final byokKeyStoreProvider = ByokKeyStoreProvider._();

/// Web e `flutter test`: só memória. Mobile: Keychain/Keystore.

final class ByokKeyStoreProvider
    extends $FunctionalProvider<ByokKeyStore, ByokKeyStore, ByokKeyStore>
    with $Provider<ByokKeyStore> {
  /// Web e `flutter test`: só memória. Mobile: Keychain/Keystore.
  ByokKeyStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'byokKeyStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$byokKeyStoreHash();

  @$internal
  @override
  $ProviderElement<ByokKeyStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ByokKeyStore create(Ref ref) {
    return byokKeyStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ByokKeyStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ByokKeyStore>(value),
    );
  }
}

String _$byokKeyStoreHash() => r'236a64105b6d21c1909c840d4a1017d1091a8cbb';

@ProviderFor(assistantSettings)
final assistantSettingsProvider = AssistantSettingsProvider._();

final class AssistantSettingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AssistantSettings>,
          AssistantSettings,
          FutureOr<AssistantSettings>
        >
    with
        $FutureModifier<AssistantSettings>,
        $FutureProvider<AssistantSettings> {
  AssistantSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantSettingsHash();

  @$internal
  @override
  $FutureProviderElement<AssistantSettings> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AssistantSettings> create(Ref ref) {
    return assistantSettings(ref);
  }
}

String _$assistantSettingsHash() => r'2cd2cce7b2ee9fb527a536d0a5cc1db1d95a647b';

/// Chave própria da pessoa logada (nunca exibida inteira).

@ProviderFor(ByokKey)
final byokKeyProvider = ByokKeyProvider._();

/// Chave própria da pessoa logada (nunca exibida inteira).
final class ByokKeyProvider extends $AsyncNotifierProvider<ByokKey, String?> {
  /// Chave própria da pessoa logada (nunca exibida inteira).
  ByokKeyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'byokKeyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$byokKeyHash();

  @$internal
  @override
  ByokKey create() => ByokKey();
}

String _$byokKeyHash() => r'40cc59e151a293ceb00e22b4ee8356f373f8a7bb';

/// Chave própria da pessoa logada (nunca exibida inteira).

abstract class _$ByokKey extends $AsyncNotifier<String?> {
  FutureOr<String?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
