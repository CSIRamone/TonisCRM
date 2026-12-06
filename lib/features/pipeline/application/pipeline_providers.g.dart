// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pipeline_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pipelineRepository)
final pipelineRepositoryProvider = PipelineRepositoryProvider._();

final class PipelineRepositoryProvider
    extends
        $FunctionalProvider<
          PipelineRepository,
          PipelineRepository,
          PipelineRepository
        >
    with $Provider<PipelineRepository> {
  PipelineRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pipelineRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pipelineRepositoryHash();

  @$internal
  @override
  $ProviderElement<PipelineRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PipelineRepository create(Ref ref) {
    return pipelineRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PipelineRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PipelineRepository>(value),
    );
  }
}

String _$pipelineRepositoryHash() =>
    r'668a9163139ed9be15da1e1ef7da89eb7e8069a8';

@ProviderFor(pipelineViewer)
final pipelineViewerProvider = PipelineViewerProvider._();

final class PipelineViewerProvider
    extends
        $FunctionalProvider<
          AsyncValue<PipelineViewer>,
          PipelineViewer,
          FutureOr<PipelineViewer>
        >
    with $FutureModifier<PipelineViewer>, $FutureProvider<PipelineViewer> {
  PipelineViewerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pipelineViewerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pipelineViewerHash();

  @$internal
  @override
  $FutureProviderElement<PipelineViewer> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PipelineViewer> create(Ref ref) {
    return pipelineViewer(ref);
  }
}

String _$pipelineViewerHash() => r'd16d878f7727eb5d27da3b5a6bb970607b57292b';

@ProviderFor(pipelineBoard)
final pipelineBoardProvider = PipelineBoardProvider._();

final class PipelineBoardProvider
    extends
        $FunctionalProvider<
          AsyncValue<PipelineBoard>,
          PipelineBoard,
          FutureOr<PipelineBoard>
        >
    with $FutureModifier<PipelineBoard>, $FutureProvider<PipelineBoard> {
  PipelineBoardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pipelineBoardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pipelineBoardHash();

  @$internal
  @override
  $FutureProviderElement<PipelineBoard> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PipelineBoard> create(Ref ref) {
    return pipelineBoard(ref);
  }
}

String _$pipelineBoardHash() => r'c8cc510e71a42a65423371b30070448627abc7cc';

@ProviderFor(pipelineStages)
final pipelineStagesProvider = PipelineStagesProvider._();

final class PipelineStagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PipelineStage>>,
          List<PipelineStage>,
          FutureOr<List<PipelineStage>>
        >
    with
        $FutureModifier<List<PipelineStage>>,
        $FutureProvider<List<PipelineStage>> {
  PipelineStagesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pipelineStagesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pipelineStagesHash();

  @$internal
  @override
  $FutureProviderElement<List<PipelineStage>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PipelineStage>> create(Ref ref) {
    return pipelineStages(ref);
  }
}

String _$pipelineStagesHash() => r'457f1d43775feddce204667a18d09a0107328262';

/// Ganhas e perdidas (a lista ao lado do quadro).

@ProviderFor(closedOpportunities)
final closedOpportunitiesProvider = ClosedOpportunitiesFamily._();

/// Ganhas e perdidas (a lista ao lado do quadro).

final class ClosedOpportunitiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<OpportunityPage>,
          OpportunityPage,
          FutureOr<OpportunityPage>
        >
    with $FutureModifier<OpportunityPage>, $FutureProvider<OpportunityPage> {
  /// Ganhas e perdidas (a lista ao lado do quadro).
  ClosedOpportunitiesProvider._({
    required ClosedOpportunitiesFamily super.from,
    required OpportunityStatus super.argument,
  }) : super(
         retry: null,
         name: r'closedOpportunitiesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$closedOpportunitiesHash();

  @override
  String toString() {
    return r'closedOpportunitiesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<OpportunityPage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<OpportunityPage> create(Ref ref) {
    final argument = this.argument as OpportunityStatus;
    return closedOpportunities(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ClosedOpportunitiesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$closedOpportunitiesHash() =>
    r'06a10008742a3619c57922e06ae0dc5e4c7d83b0';

/// Ganhas e perdidas (a lista ao lado do quadro).

final class ClosedOpportunitiesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<OpportunityPage>,
          OpportunityStatus
        > {
  ClosedOpportunitiesFamily._()
    : super(
        retry: null,
        name: r'closedOpportunitiesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Ganhas e perdidas (a lista ao lado do quadro).

  ClosedOpportunitiesProvider call(OpportunityStatus status) =>
      ClosedOpportunitiesProvider._(argument: status, from: this);

  @override
  String toString() => r'closedOpportunitiesProvider';
}

@ProviderFor(opportunityDetail)
final opportunityDetailProvider = OpportunityDetailFamily._();

final class OpportunityDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<Opportunity>,
          Opportunity,
          FutureOr<Opportunity>
        >
    with $FutureModifier<Opportunity>, $FutureProvider<Opportunity> {
  OpportunityDetailProvider._({
    required OpportunityDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'opportunityDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$opportunityDetailHash();

  @override
  String toString() {
    return r'opportunityDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Opportunity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Opportunity> create(Ref ref) {
    final argument = this.argument as String;
    return opportunityDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OpportunityDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$opportunityDetailHash() => r'a2fca9d3c8cee90b10ef9f1ba557af3e11f1af82';

final class OpportunityDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Opportunity>, String> {
  OpportunityDetailFamily._()
    : super(
        retry: null,
        name: r'opportunityDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OpportunityDetailProvider call(String opportunityId) =>
      OpportunityDetailProvider._(argument: opportunityId, from: this);

  @override
  String toString() => r'opportunityDetailProvider';
}
