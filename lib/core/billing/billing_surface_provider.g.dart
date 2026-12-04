// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_surface_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Superfície de cobrança efetiva desta build/plataforma.
///
/// Sem `client-config` (carregando, offline ou erro) é `infoOnly`: nunca mostra preço por
/// falta de informação.

@ProviderFor(billingSurface)
final billingSurfaceProvider = BillingSurfaceProvider._();

/// Superfície de cobrança efetiva desta build/plataforma.
///
/// Sem `client-config` (carregando, offline ou erro) é `infoOnly`: nunca mostra preço por
/// falta de informação.

final class BillingSurfaceProvider
    extends $FunctionalProvider<BillingSurface, BillingSurface, BillingSurface>
    with $Provider<BillingSurface> {
  /// Superfície de cobrança efetiva desta build/plataforma.
  ///
  /// Sem `client-config` (carregando, offline ou erro) é `infoOnly`: nunca mostra preço por
  /// falta de informação.
  BillingSurfaceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingSurfaceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingSurfaceHash();

  @$internal
  @override
  $ProviderElement<BillingSurface> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BillingSurface create(Ref ref) {
    return billingSurface(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BillingSurface value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BillingSurface>(value),
    );
  }
}

String _$billingSurfaceHash() => r'c9acbbd861c244dbca7736551df2dc7a7c4023b4';
