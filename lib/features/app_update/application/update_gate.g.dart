// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_gate.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Bloqueia só quando o servidor confirma que a versão é antiga.
///
/// Carregando, sem conexão ou com erro, o app segue: o uso offline é suportado e o
/// servidor recusa clientes antigos nos endpoints autenticados.

@ProviderFor(updateGate)
final updateGateProvider = UpdateGateProvider._();

/// Bloqueia só quando o servidor confirma que a versão é antiga.
///
/// Carregando, sem conexão ou com erro, o app segue: o uso offline é suportado e o
/// servidor recusa clientes antigos nos endpoints autenticados.

final class UpdateGateProvider
    extends $FunctionalProvider<UpdateGate, UpdateGate, UpdateGate>
    with $Provider<UpdateGate> {
  /// Bloqueia só quando o servidor confirma que a versão é antiga.
  ///
  /// Carregando, sem conexão ou com erro, o app segue: o uso offline é suportado e o
  /// servidor recusa clientes antigos nos endpoints autenticados.
  UpdateGateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateGateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateGateHash();

  @$internal
  @override
  $ProviderElement<UpdateGate> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UpdateGate create(Ref ref) {
    return updateGate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateGate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateGate>(value),
    );
  }
}

String _$updateGateHash() => r'bc2583dee8dd4c5ae9f33aa8d4d44202aa419160';
