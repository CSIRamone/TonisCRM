// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agenda_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(agendaRepository)
final agendaRepositoryProvider = AgendaRepositoryProvider._();

final class AgendaRepositoryProvider
    extends
        $FunctionalProvider<
          AgendaRepository,
          AgendaRepository,
          AgendaRepository
        >
    with $Provider<AgendaRepository> {
  AgendaRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaRepositoryHash();

  @$internal
  @override
  $ProviderElement<AgendaRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AgendaRepository create(Ref ref) {
    return agendaRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AgendaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AgendaRepository>(value),
    );
  }
}

String _$agendaRepositoryHash() => r'107f868aa54942b0a1d6b7f17261ce32c53c55bd';

/// Quem está vendo: o check-in é só de quem é o compromisso.

@ProviderFor(agendaViewerId)
final agendaViewerIdProvider = AgendaViewerIdProvider._();

/// Quem está vendo: o check-in é só de quem é o compromisso.

final class AgendaViewerIdProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// Quem está vendo: o check-in é só de quem é o compromisso.
  AgendaViewerIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaViewerIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaViewerIdHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return agendaViewerId(ref);
  }
}

String _$agendaViewerIdHash() => r'68f7fc25178aee624c1c4ec7de75089ea76d70df';

/// Relógio da tela (trocável nos testes).

@ProviderFor(agendaNow)
final agendaNowProvider = AgendaNowProvider._();

/// Relógio da tela (trocável nos testes).

final class AgendaNowProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// Relógio da tela (trocável nos testes).
  AgendaNowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaNowProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaNowHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return agendaNow(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$agendaNowHash() => r'b7b563a87999a2c30359724e5004b2a23ddf3dd0';

/// Dia mostrado na pauta (meia-noite local).

@ProviderFor(AgendaDay)
final agendaDayProvider = AgendaDayProvider._();

/// Dia mostrado na pauta (meia-noite local).
final class AgendaDayProvider extends $NotifierProvider<AgendaDay, DateTime> {
  /// Dia mostrado na pauta (meia-noite local).
  AgendaDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaDayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaDayHash();

  @$internal
  @override
  AgendaDay create() => AgendaDay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$agendaDayHash() => r'8bbe339a27b2b2dc9702d5eb49402b3fb0885551';

/// Dia mostrado na pauta (meia-noite local).

abstract class _$AgendaDay extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(agendaDayItems)
final agendaDayItemsProvider = AgendaDayItemsProvider._();

final class AgendaDayItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AgendaItem>>,
          List<AgendaItem>,
          FutureOr<List<AgendaItem>>
        >
    with $FutureModifier<List<AgendaItem>>, $FutureProvider<List<AgendaItem>> {
  AgendaDayItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaDayItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaDayItemsHash();

  @$internal
  @override
  $FutureProviderElement<List<AgendaItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AgendaItem>> create(Ref ref) {
    return agendaDayItems(ref);
  }
}

String _$agendaDayItemsHash() => r'71dd20796abb74efcc82d373df14ab914cdea3ac';

@ProviderFor(agendaOverdue)
final agendaOverdueProvider = AgendaOverdueProvider._();

final class AgendaOverdueProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AgendaItem>>,
          List<AgendaItem>,
          FutureOr<List<AgendaItem>>
        >
    with $FutureModifier<List<AgendaItem>>, $FutureProvider<List<AgendaItem>> {
  AgendaOverdueProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agendaOverdueProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agendaOverdueHash();

  @$internal
  @override
  $FutureProviderElement<List<AgendaItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AgendaItem>> create(Ref ref) {
    return agendaOverdue(ref);
  }
}

String _$agendaOverdueHash() => r'1a9e109c74d3c56ed214594336073991a33a2ee8';

@ProviderFor(agendaItem)
final agendaItemProvider = AgendaItemFamily._();

final class AgendaItemProvider
    extends
        $FunctionalProvider<
          AsyncValue<AgendaItem>,
          AgendaItem,
          FutureOr<AgendaItem>
        >
    with $FutureModifier<AgendaItem>, $FutureProvider<AgendaItem> {
  AgendaItemProvider._({
    required AgendaItemFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'agendaItemProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$agendaItemHash();

  @override
  String toString() {
    return r'agendaItemProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AgendaItem> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AgendaItem> create(Ref ref) {
    final argument = this.argument as String;
    return agendaItem(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AgendaItemProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$agendaItemHash() => r'94ebaa439fadc8bd10468f697f0aab3e9c55a3fc';

final class AgendaItemFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AgendaItem>, String> {
  AgendaItemFamily._()
    : super(
        retry: null,
        name: r'agendaItemProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AgendaItemProvider call(String itemId) =>
      AgendaItemProvider._(argument: itemId, from: this);

  @override
  String toString() => r'agendaItemProvider';
}

/// Posição pontual, pedida só no toque de "Fazer check-in". Trocável nos testes.

@ProviderFor(locationReader)
final locationReaderProvider = LocationReaderProvider._();

/// Posição pontual, pedida só no toque de "Fazer check-in". Trocável nos testes.

final class LocationReaderProvider
    extends $FunctionalProvider<LocationReader, LocationReader, LocationReader>
    with $Provider<LocationReader> {
  /// Posição pontual, pedida só no toque de "Fazer check-in". Trocável nos testes.
  LocationReaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationReaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationReaderHash();

  @$internal
  @override
  $ProviderElement<LocationReader> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocationReader create(Ref ref) {
    return locationReader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocationReader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocationReader>(value),
    );
  }
}

String _$locationReaderHash() => r'8bc07c1d85b82c0f01afc8960d2adfe7618313a4';
