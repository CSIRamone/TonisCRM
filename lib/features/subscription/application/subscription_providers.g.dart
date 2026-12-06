// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(subscriptionRepository)
final subscriptionRepositoryProvider = SubscriptionRepositoryProvider._();

final class SubscriptionRepositoryProvider
    extends
        $FunctionalProvider<
          SubscriptionRepository,
          SubscriptionRepository,
          SubscriptionRepository
        >
    with $Provider<SubscriptionRepository> {
  SubscriptionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subscriptionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subscriptionRepositoryHash();

  @$internal
  @override
  $ProviderElement<SubscriptionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubscriptionRepository create(Ref ref) {
    return subscriptionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubscriptionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubscriptionRepository>(value),
    );
  }
}

String _$subscriptionRepositoryHash() =>
    r'21a0d5f3fc5fca24089fb8c457c93e84fa0d8762';

/// Assinatura da empresa da sessão. Refeita quando a sessão muda.

@ProviderFor(subscriptionView)
final subscriptionViewProvider = SubscriptionViewProvider._();

/// Assinatura da empresa da sessão. Refeita quando a sessão muda.

final class SubscriptionViewProvider
    extends
        $FunctionalProvider<
          AsyncValue<SubscriptionView>,
          SubscriptionView,
          FutureOr<SubscriptionView>
        >
    with $FutureModifier<SubscriptionView>, $FutureProvider<SubscriptionView> {
  /// Assinatura da empresa da sessão. Refeita quando a sessão muda.
  SubscriptionViewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subscriptionViewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subscriptionViewHash();

  @$internal
  @override
  $FutureProviderElement<SubscriptionView> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SubscriptionView> create(Ref ref) {
    return subscriptionView(ref);
  }
}

String _$subscriptionViewHash() => r'89d6fa9385ea58cd9b939b6aeee419fb1aaaeea8';

/// Planos à venda. Só é lido dentro de código protegido por `kBillingUiCompiled`.

@ProviderFor(planOffers)
final planOffersProvider = PlanOffersProvider._();

/// Planos à venda. Só é lido dentro de código protegido por `kBillingUiCompiled`.

final class PlanOffersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PlanOffer>>,
          List<PlanOffer>,
          FutureOr<List<PlanOffer>>
        >
    with $FutureModifier<List<PlanOffer>>, $FutureProvider<List<PlanOffer>> {
  /// Planos à venda. Só é lido dentro de código protegido por `kBillingUiCompiled`.
  PlanOffersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planOffersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planOffersHash();

  @$internal
  @override
  $FutureProviderElement<List<PlanOffer>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PlanOffer>> create(Ref ref) {
    return planOffers(ref);
  }
}

String _$planOffersHash() => r'47946e3e9ad87da2e9374b19070579c952a48824';

/// Cancelar e retomar. O servidor decide (titular, step-up, estado); aqui só chama e relê.

@ProviderFor(SubscriptionActions)
final subscriptionActionsProvider = SubscriptionActionsProvider._();

/// Cancelar e retomar. O servidor decide (titular, step-up, estado); aqui só chama e relê.
final class SubscriptionActionsProvider
    extends $NotifierProvider<SubscriptionActions, bool> {
  /// Cancelar e retomar. O servidor decide (titular, step-up, estado); aqui só chama e relê.
  SubscriptionActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subscriptionActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subscriptionActionsHash();

  @$internal
  @override
  SubscriptionActions create() => SubscriptionActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$subscriptionActionsHash() =>
    r'268a18195ad315e9249060ac8e79169c2bddca88';

/// Cancelar e retomar. O servidor decide (titular, step-up, estado); aqui só chama e relê.

abstract class _$SubscriptionActions extends $Notifier<bool> {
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
