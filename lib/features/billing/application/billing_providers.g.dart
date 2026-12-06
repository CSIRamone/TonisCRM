// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(billingRepository)
final billingRepositoryProvider = BillingRepositoryProvider._();

final class BillingRepositoryProvider
    extends
        $FunctionalProvider<
          BillingRepository,
          BillingRepository,
          BillingRepository
        >
    with $Provider<BillingRepository> {
  BillingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingRepositoryHash();

  @$internal
  @override
  $ProviderElement<BillingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BillingRepository create(Ref ref) {
    return billingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BillingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BillingRepository>(value),
    );
  }
}

String _$billingRepositoryHash() => r'c444da3bfc9c1907523a629c04a2f79da9852d52';

/// Últimas faturas da empresa (só admins; o servidor confere o papel).

@ProviderFor(invoices)
final invoicesProvider = InvoicesProvider._();

/// Últimas faturas da empresa (só admins; o servidor confere o papel).

final class InvoicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Invoice>>,
          List<Invoice>,
          FutureOr<List<Invoice>>
        >
    with $FutureModifier<List<Invoice>>, $FutureProvider<List<Invoice>> {
  /// Últimas faturas da empresa (só admins; o servidor confere o papel).
  InvoicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'invoicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$invoicesHash();

  @$internal
  @override
  $FutureProviderElement<List<Invoice>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Invoice>> create(Ref ref) {
    return invoices(ref);
  }
}

String _$invoicesHash() => r'813feb33ec60c4d280117ebe8303203848adcae2';

/// Dados de faturamento da empresa (só admins).

@ProviderFor(billingProfile)
final billingProfileProvider = BillingProfileProvider._();

/// Dados de faturamento da empresa (só admins).

final class BillingProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<BillingProfile>,
          BillingProfile,
          FutureOr<BillingProfile>
        >
    with $FutureModifier<BillingProfile>, $FutureProvider<BillingProfile> {
  /// Dados de faturamento da empresa (só admins).
  BillingProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingProfileHash();

  @$internal
  @override
  $FutureProviderElement<BillingProfile> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BillingProfile> create(Ref ref) {
    return billingProfile(ref);
  }
}

String _$billingProfileHash() => r'6c8f0901e0924b6bbac2ad0d94f49ef5ef2ed9de';

/// Grava os dados de faturamento e atualiza a leitura.

@ProviderFor(BillingProfileSaver)
final billingProfileSaverProvider = BillingProfileSaverProvider._();

/// Grava os dados de faturamento e atualiza a leitura.
final class BillingProfileSaverProvider
    extends $NotifierProvider<BillingProfileSaver, bool> {
  /// Grava os dados de faturamento e atualiza a leitura.
  BillingProfileSaverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingProfileSaverProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingProfileSaverHash();

  @$internal
  @override
  BillingProfileSaver create() => BillingProfileSaver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$billingProfileSaverHash() =>
    r'113210941c97f828915eb0fd6a70560e65def31d';

/// Grava os dados de faturamento e atualiza a leitura.

abstract class _$BillingProfileSaver extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Acompanha uma fatura até ela sair dos estados abertos.
///
/// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
/// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.

@ProviderFor(InvoiceWatch)
final invoiceWatchProvider = InvoiceWatchFamily._();

/// Acompanha uma fatura até ela sair dos estados abertos.
///
/// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
/// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.
final class InvoiceWatchProvider
    extends $AsyncNotifierProvider<InvoiceWatch, Invoice> {
  /// Acompanha uma fatura até ela sair dos estados abertos.
  ///
  /// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
  /// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.
  InvoiceWatchProvider._({
    required InvoiceWatchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'invoiceWatchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$invoiceWatchHash();

  @override
  String toString() {
    return r'invoiceWatchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InvoiceWatch create() => InvoiceWatch();

  @override
  bool operator ==(Object other) {
    return other is InvoiceWatchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$invoiceWatchHash() => r'd17dc0d56c13242ad6759c5915a6aacee2f0ca29';

/// Acompanha uma fatura até ela sair dos estados abertos.
///
/// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
/// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.

final class InvoiceWatchFamily extends $Family
    with
        $ClassFamilyOverride<
          InvoiceWatch,
          AsyncValue<Invoice>,
          Invoice,
          FutureOr<Invoice>,
          String
        > {
  InvoiceWatchFamily._()
    : super(
        retry: null,
        name: r'invoiceWatchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Acompanha uma fatura até ela sair dos estados abertos.
  ///
  /// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
  /// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.

  InvoiceWatchProvider call(String invoiceId) =>
      InvoiceWatchProvider._(argument: invoiceId, from: this);

  @override
  String toString() => r'invoiceWatchProvider';
}

/// Acompanha uma fatura até ela sair dos estados abertos.
///
/// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
/// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.

abstract class _$InvoiceWatch extends $AsyncNotifier<Invoice> {
  late final _$args = ref.$arg as String;
  String get invoiceId => _$args;

  FutureOr<Invoice> build(String invoiceId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Invoice>, Invoice>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Invoice>, Invoice>,
              AsyncValue<Invoice>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// Fluxo de pagamento: cotar (valor do servidor), confirmar e gerar o Pix.

@ProviderFor(PixCheckout)
final pixCheckoutProvider = PixCheckoutProvider._();

/// Fluxo de pagamento: cotar (valor do servidor), confirmar e gerar o Pix.
final class PixCheckoutProvider extends $NotifierProvider<PixCheckout, bool> {
  /// Fluxo de pagamento: cotar (valor do servidor), confirmar e gerar o Pix.
  PixCheckoutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pixCheckoutProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pixCheckoutHash();

  @$internal
  @override
  PixCheckout create() => PixCheckout();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$pixCheckoutHash() => r'5cb7f9d0da1add30757b4e7a428a3dbaf8f3351c';

/// Fluxo de pagamento: cotar (valor do servidor), confirmar e gerar o Pix.

abstract class _$PixCheckout extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
