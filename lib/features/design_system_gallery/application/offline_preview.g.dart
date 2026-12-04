// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_preview.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Simula o estado offline na galeria. O estado real virá do módulo de sync.

@ProviderFor(OfflinePreview)
final offlinePreviewProvider = OfflinePreviewProvider._();

/// Simula o estado offline na galeria. O estado real virá do módulo de sync.
final class OfflinePreviewProvider
    extends $NotifierProvider<OfflinePreview, bool> {
  /// Simula o estado offline na galeria. O estado real virá do módulo de sync.
  OfflinePreviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'offlinePreviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$offlinePreviewHash();

  @$internal
  @override
  OfflinePreview create() => OfflinePreview();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$offlinePreviewHash() => r'6609c6038a8d70da9375adba0f6efe772ac2da3e';

/// Simula o estado offline na galeria. O estado real virá do módulo de sync.

abstract class _$OfflinePreview extends $Notifier<bool> {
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
