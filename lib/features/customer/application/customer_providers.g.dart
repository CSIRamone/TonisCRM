// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(customerRepository)
final customerRepositoryProvider = CustomerRepositoryProvider._();

final class CustomerRepositoryProvider
    extends
        $FunctionalProvider<
          CustomerRepository,
          CustomerRepository,
          CustomerRepository
        >
    with $Provider<CustomerRepository> {
  CustomerRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerRepositoryHash();

  @$internal
  @override
  $ProviderElement<CustomerRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CustomerRepository create(Ref ref) {
    return customerRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerRepository>(value),
    );
  }
}

String _$customerRepositoryHash() =>
    r'5600a452ba7279cb6d145f1d318147144470f073';

@ProviderFor(customerViewer)
final customerViewerProvider = CustomerViewerProvider._();

final class CustomerViewerProvider
    extends
        $FunctionalProvider<
          AsyncValue<CustomerViewer>,
          CustomerViewer,
          FutureOr<CustomerViewer>
        >
    with $FutureModifier<CustomerViewer>, $FutureProvider<CustomerViewer> {
  CustomerViewerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerViewerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerViewerHash();

  @$internal
  @override
  $FutureProviderElement<CustomerViewer> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CustomerViewer> create(Ref ref) {
    return customerViewer(ref);
  }
}

String _$customerViewerHash() => r'c3390508a9d2623d256691fcb78195adfc8a713d';

/// Busca, etiqueta e arquivados.

@ProviderFor(CustomerQueryController)
final customerQueryControllerProvider = CustomerQueryControllerProvider._();

/// Busca, etiqueta e arquivados.
final class CustomerQueryControllerProvider
    extends $NotifierProvider<CustomerQueryController, CustomerQuery> {
  /// Busca, etiqueta e arquivados.
  CustomerQueryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerQueryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerQueryControllerHash();

  @$internal
  @override
  CustomerQueryController create() => CustomerQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerQuery>(value),
    );
  }
}

String _$customerQueryControllerHash() =>
    r'089e58501052f92c0b0b882bf0f55df4ad6893c9';

/// Busca, etiqueta e arquivados.

abstract class _$CustomerQueryController extends $Notifier<CustomerQuery> {
  CustomerQuery build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<CustomerQuery, CustomerQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CustomerQuery, CustomerQuery>,
              CustomerQuery,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Lista paginada; muda o filtro, recomeça da 1ª página.

@ProviderFor(CustomerListController)
final customerListControllerProvider = CustomerListControllerProvider._();

/// Lista paginada; muda o filtro, recomeça da 1ª página.
final class CustomerListControllerProvider
    extends $AsyncNotifierProvider<CustomerListController, CustomerList> {
  /// Lista paginada; muda o filtro, recomeça da 1ª página.
  CustomerListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerListControllerHash();

  @$internal
  @override
  CustomerListController create() => CustomerListController();
}

String _$customerListControllerHash() =>
    r'5481484968307e3f46f1c004c6ad39013b78fe81';

/// Lista paginada; muda o filtro, recomeça da 1ª página.

abstract class _$CustomerListController extends $AsyncNotifier<CustomerList> {
  FutureOr<CustomerList> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CustomerList>, CustomerList>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomerList>, CustomerList>,
              AsyncValue<CustomerList>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(customerTags)
final customerTagsProvider = CustomerTagsProvider._();

final class CustomerTagsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTag>>,
          List<CustomerTag>,
          FutureOr<List<CustomerTag>>
        >
    with
        $FutureModifier<List<CustomerTag>>,
        $FutureProvider<List<CustomerTag>> {
  CustomerTagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerTagsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerTagsHash();

  @$internal
  @override
  $FutureProviderElement<List<CustomerTag>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTag>> create(Ref ref) {
    return customerTags(ref);
  }
}

String _$customerTagsHash() => r'21a8b783985e7f2d7efab6a92dca484c91ca4747';

@ProviderFor(customerDetail)
final customerDetailProvider = CustomerDetailFamily._();

final class CustomerDetailProvider
    extends
        $FunctionalProvider<AsyncValue<Customer>, Customer, FutureOr<Customer>>
    with $FutureModifier<Customer>, $FutureProvider<Customer> {
  CustomerDetailProvider._({
    required CustomerDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'customerDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customerDetailHash();

  @override
  String toString() {
    return r'customerDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Customer> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Customer> create(Ref ref) {
    final argument = this.argument as String;
    return customerDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CustomerDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customerDetailHash() => r'2755fe80c4a8819426643e910f093c00acdcfd76';

final class CustomerDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Customer>, String> {
  CustomerDetailFamily._()
    : super(
        retry: null,
        name: r'customerDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CustomerDetailProvider call(String customerId) =>
      CustomerDetailProvider._(argument: customerId, from: this);

  @override
  String toString() => r'customerDetailProvider';
}

/// Abre o seletor de arquivos. Trocável nos testes.

@ProviderFor(csvPicker)
final csvPickerProvider = CsvPickerProvider._();

/// Abre o seletor de arquivos. Trocável nos testes.

final class CsvPickerProvider
    extends $FunctionalProvider<CsvPicker, CsvPicker, CsvPicker>
    with $Provider<CsvPicker> {
  /// Abre o seletor de arquivos. Trocável nos testes.
  CsvPickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'csvPickerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$csvPickerHash();

  @$internal
  @override
  $ProviderElement<CsvPicker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CsvPicker create(Ref ref) {
    return csvPicker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CsvPicker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CsvPicker>(value),
    );
  }
}

String _$csvPickerHash() => r'25838da98738cdd3ae7592ec1feb1da24f913e49';
