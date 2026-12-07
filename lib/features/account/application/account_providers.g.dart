// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(accountRepository)
final accountRepositoryProvider = AccountRepositoryProvider._();

final class AccountRepositoryProvider
    extends
        $FunctionalProvider<
          AccountRepository,
          AccountRepository,
          AccountRepository
        >
    with $Provider<AccountRepository> {
  AccountRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountRepositoryHash();

  @$internal
  @override
  $ProviderElement<AccountRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountRepository create(Ref ref) {
    return accountRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountRepository>(value),
    );
  }
}

String _$accountRepositoryHash() => r'd6f9a21754bc2ca3ffc50cd8ba42ca03dbba6c68';

@ProviderFor(deletionPreview)
final deletionPreviewProvider = DeletionPreviewProvider._();

final class DeletionPreviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeletionPreview>,
          DeletionPreview,
          FutureOr<DeletionPreview>
        >
    with $FutureModifier<DeletionPreview>, $FutureProvider<DeletionPreview> {
  DeletionPreviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deletionPreviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deletionPreviewHash();

  @$internal
  @override
  $FutureProviderElement<DeletionPreview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeletionPreview> create(Ref ref) {
    return deletionPreview(ref);
  }
}

String _$deletionPreviewHash() => r'26a0c7eef581af5691242a534c36b745df43e0a5';

/// Exclui a conta e limpa o aparelho: chave própria da IA, sessão e cópia offline
/// (a saída da sessão já apaga a cópia local).

@ProviderFor(AccountDeletion)
final accountDeletionProvider = AccountDeletionProvider._();

/// Exclui a conta e limpa o aparelho: chave própria da IA, sessão e cópia offline
/// (a saída da sessão já apaga a cópia local).
final class AccountDeletionProvider
    extends $NotifierProvider<AccountDeletion, void> {
  /// Exclui a conta e limpa o aparelho: chave própria da IA, sessão e cópia offline
  /// (a saída da sessão já apaga a cópia local).
  AccountDeletionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountDeletionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountDeletionHash();

  @$internal
  @override
  AccountDeletion create() => AccountDeletion();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$accountDeletionHash() => r'f9060d0d4b11ab2957e3d84060e55f9e85a94a29';

/// Exclui a conta e limpa o aparelho: chave própria da IA, sessão e cópia offline
/// (a saída da sessão já apaga a cópia local).

abstract class _$AccountDeletion extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
