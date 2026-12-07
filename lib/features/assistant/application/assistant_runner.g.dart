// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_runner.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(assistantRunner)
final assistantRunnerProvider = AssistantRunnerProvider._();

final class AssistantRunnerProvider
    extends
        $FunctionalProvider<AssistantRunner, AssistantRunner, AssistantRunner>
    with $Provider<AssistantRunner> {
  AssistantRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantRunnerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantRunnerHash();

  @$internal
  @override
  $ProviderElement<AssistantRunner> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AssistantRunner create(Ref ref) {
    return assistantRunner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssistantRunner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssistantRunner>(value),
    );
  }
}

String _$assistantRunnerHash() => r'af606263dbdadc0d1a9603561186b2ffacc81e5c';
