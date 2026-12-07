// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(onboarding)
final onboardingProvider = OnboardingProvider._();

final class OnboardingProvider
    extends
        $FunctionalProvider<
          AsyncValue<Onboarding>,
          Onboarding,
          FutureOr<Onboarding>
        >
    with $FutureModifier<Onboarding>, $FutureProvider<Onboarding> {
  OnboardingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingHash();

  @$internal
  @override
  $FutureProviderElement<Onboarding> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Onboarding> create(Ref ref) {
    return onboarding(ref);
  }
}

String _$onboardingHash() => r'694e73dc045417176989a57ec71fe825d22889b2';

/// "Ocultar" vale até fechar o app (a lista some sozinha quando tudo estiver feito).

@ProviderFor(OnboardingDismissed)
final onboardingDismissedProvider = OnboardingDismissedProvider._();

/// "Ocultar" vale até fechar o app (a lista some sozinha quando tudo estiver feito).
final class OnboardingDismissedProvider
    extends $NotifierProvider<OnboardingDismissed, bool> {
  /// "Ocultar" vale até fechar o app (a lista some sozinha quando tudo estiver feito).
  OnboardingDismissedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingDismissedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingDismissedHash();

  @$internal
  @override
  OnboardingDismissed create() => OnboardingDismissed();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$onboardingDismissedHash() =>
    r'341ddafe5507251c204d1f83d4011ee8d8f0de92';

/// "Ocultar" vale até fechar o app (a lista some sozinha quando tudo estiver feito).

abstract class _$OnboardingDismissed extends $Notifier<bool> {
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
