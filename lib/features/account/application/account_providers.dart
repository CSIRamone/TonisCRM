import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/network/network_providers.dart';
import '../../assistant/application/assistant_providers.dart';
import '../data/account_repository.dart';

part 'account_providers.g.dart';

@Riverpod(keepAlive: true)
AccountRepository accountRepository(Ref ref) =>
    AccountRepository(ref.watch(apiClientProvider));

@riverpod
Future<DeletionPreview> deletionPreview(Ref ref) =>
    ref.watch(accountRepositoryProvider).deletionPreview();

/// Exclui a conta e limpa o aparelho: chave própria da IA, sessão e cópia offline
/// (a saída da sessão já apaga a cópia local).
@riverpod
class AccountDeletion extends _$AccountDeletion {
  @override
  void build() {}

  Future<void> delete(String confirmation) async {
    await ref.read(accountRepositoryProvider).deleteAccount(confirmation);
    await ref.read(byokKeyProvider.notifier).save(null);
    await ref.read(authControllerProvider.notifier).logout();
  }
}
