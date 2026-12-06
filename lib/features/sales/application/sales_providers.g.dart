// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(salesRepository)
final salesRepositoryProvider = SalesRepositoryProvider._();

final class SalesRepositoryProvider
    extends
        $FunctionalProvider<SalesRepository, SalesRepository, SalesRepository>
    with $Provider<SalesRepository> {
  SalesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'salesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$salesRepositoryHash();

  @$internal
  @override
  $ProviderElement<SalesRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SalesRepository create(Ref ref) {
    return salesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SalesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SalesRepository>(value),
    );
  }
}

String _$salesRepositoryHash() => r'315700f03487065f593663c0561a5b7796d6035d';

@ProviderFor(salesViewer)
final salesViewerProvider = SalesViewerProvider._();

final class SalesViewerProvider
    extends
        $FunctionalProvider<
          AsyncValue<SalesViewer>,
          SalesViewer,
          FutureOr<SalesViewer>
        >
    with $FutureModifier<SalesViewer>, $FutureProvider<SalesViewer> {
  SalesViewerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'salesViewerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$salesViewerHash();

  @$internal
  @override
  $FutureProviderElement<SalesViewer> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SalesViewer> create(Ref ref) {
    return salesViewer(ref);
  }
}

String _$salesViewerHash() => r'f1836dad6607761a5c3e521dee2835b7e9787fb4';

@ProviderFor(productList)
final productListProvider = ProductListFamily._();

final class ProductListProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProductPage>,
          ProductPage,
          FutureOr<ProductPage>
        >
    with $FutureModifier<ProductPage>, $FutureProvider<ProductPage> {
  ProductListProvider._({
    required ProductListFamily super.from,
    required ProductQuery super.argument,
  }) : super(
         retry: null,
         name: r'productListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productListHash();

  @override
  String toString() {
    return r'productListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProductPage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProductPage> create(Ref ref) {
    final argument = this.argument as ProductQuery;
    return productList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productListHash() => r'1746f39b1c199138872f47203aa272ba95615f88';

final class ProductListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProductPage>, ProductQuery> {
  ProductListFamily._()
    : super(
        retry: null,
        name: r'productListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductListProvider call(ProductQuery query) =>
      ProductListProvider._(argument: query, from: this);

  @override
  String toString() => r'productListProvider';
}

/// Filtro de situação da lista de vendas (`null`: todas).

@ProviderFor(SaleStatusFilter)
final saleStatusFilterProvider = SaleStatusFilterProvider._();

/// Filtro de situação da lista de vendas (`null`: todas).
final class SaleStatusFilterProvider
    extends $NotifierProvider<SaleStatusFilter, SaleStatus?> {
  /// Filtro de situação da lista de vendas (`null`: todas).
  SaleStatusFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleStatusFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleStatusFilterHash();

  @$internal
  @override
  SaleStatusFilter create() => SaleStatusFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaleStatus? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaleStatus?>(value),
    );
  }
}

String _$saleStatusFilterHash() => r'1c902b8eecbcf02f7ef35df46035172b48a6a7d0';

/// Filtro de situação da lista de vendas (`null`: todas).

abstract class _$SaleStatusFilter extends $Notifier<SaleStatus?> {
  SaleStatus? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SaleStatus?, SaleStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaleStatus?, SaleStatus?>,
              SaleStatus?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(SaleListController)
final saleListControllerProvider = SaleListControllerProvider._();

final class SaleListControllerProvider
    extends $AsyncNotifierProvider<SaleListController, SaleList> {
  SaleListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saleListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saleListControllerHash();

  @$internal
  @override
  SaleListController create() => SaleListController();
}

String _$saleListControllerHash() =>
    r'2bcbeea69bd8fe46aae1987d0898523aec785ffb';

abstract class _$SaleListController extends $AsyncNotifier<SaleList> {
  FutureOr<SaleList> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SaleList>, SaleList>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SaleList>, SaleList>,
              AsyncValue<SaleList>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(saleDetail)
final saleDetailProvider = SaleDetailFamily._();

final class SaleDetailProvider
    extends $FunctionalProvider<AsyncValue<Sale>, Sale, FutureOr<Sale>>
    with $FutureModifier<Sale>, $FutureProvider<Sale> {
  SaleDetailProvider._({
    required SaleDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'saleDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saleDetailHash();

  @override
  String toString() {
    return r'saleDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Sale> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Sale> create(Ref ref) {
    final argument = this.argument as String;
    return saleDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SaleDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saleDetailHash() => r'e3b1d08ce8d7a1b92dbc788e402f10f9e99f07b1';

final class SaleDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Sale>, String> {
  SaleDetailFamily._()
    : super(
        retry: null,
        name: r'saleDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SaleDetailProvider call(String saleId) =>
      SaleDetailProvider._(argument: saleId, from: this);

  @override
  String toString() => r'saleDetailProvider';
}
