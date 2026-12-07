import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../data/anthropic_direct_client.dart';
import '../data/assistant_repository.dart';
import '../data/byok_key_store.dart';
import '../domain/assistant_models.dart';

part 'assistant_providers.g.dart';

@Riverpod(keepAlive: true)
AssistantRepository assistantRepository(Ref ref) =>
    AssistantRepository(ref.watch(apiClientProvider));

@Riverpod(keepAlive: true)
AnthropicDirectClient anthropicDirectClient(Ref ref) =>
    AnthropicDirectClient(ref.watch(httpClientProvider));

/// Web e `flutter test`: só memória. Mobile: Keychain/Keystore.
@Riverpod(keepAlive: true)
ByokKeyStore byokKeyStore(Ref ref) =>
    kIsWeb ? MemoryByokKeyStore() : SecureByokKeyStore();

@riverpod
Future<AssistantSettings> assistantSettings(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(assistantRepositoryProvider).settings();
}

/// Chave própria da pessoa logada (nunca exibida inteira).
@riverpod
class ByokKey extends _$ByokKey {
  @override
  Future<String?> build() async {
    final memberId = ref.watch(
      sessionControllerProvider.select((Session? s) => s?.memberId),
    );
    if (memberId == null) return null;
    return ref.watch(byokKeyStoreProvider).read(memberId);
  }

  Future<void> save(String? key) async {
    final memberId = ref.read(sessionControllerProvider)?.memberId;
    if (memberId == null) return;
    final clean = key?.trim();
    await ref
        .read(byokKeyStoreProvider)
        .write(memberId, clean == null || clean.isEmpty ? null : clean);
    ref.invalidateSelf();
  }
}
