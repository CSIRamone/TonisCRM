import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/local/local_database.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/sync/sync_controller.dart';

final _syncNoticesProvider = FutureProvider.autoDispose<List<SyncNotice>>((
  ref,
) {
  ref.watch(syncControllerProvider.select((s) => s.notices));
  return ref.read(syncControllerProvider.notifier).notices();
});

/// `/sincronizacao`: estado do sync do aparelho e as alterações que o servidor recusou
/// (o servidor vence; a cópia local já voltou ao que está lá).
class SyncPage extends ConsumerWidget {
  const SyncPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncControllerProvider);
    final text = Theme.of(context).textTheme;
    final last = status.lastSyncAt;
    final fmt = DateFormat("dd/MM 'às' HH:mm", 'pt_BR');
    return Scaffold(
      appBar: AppBar(title: const Text('Sincronização')),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          ConcreteBlock(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.online ? 'Conectado' : 'Sem conexão',
                  style: text.titleMedium,
                ),
                Text(
                  last == null
                      ? 'Ainda não sincronizado neste aparelho.'
                      : 'Última sincronização: ${fmt.format(last.toLocal())}',
                ),
                Text(switch (status.pending) {
                  0 => 'Nenhuma alteração aguardando envio.',
                  1 => '1 alteração aguardando envio.',
                  final n => '$n alterações aguardando envio.',
                }),
                const SizedBox(height: ConcreteSpacing.sm),
                OutlinedButton(
                  onPressed: status.syncing
                      ? null
                      : () => ref.read(syncControllerProvider.notifier).sync(),
                  child: Text(
                    status.syncing ? 'Sincronizando…' : 'Sincronizar agora',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ConcreteSpacing.md),
          Text('Alterações não aplicadas', style: text.titleMedium),
          ...switch (ref.watch(_syncNoticesProvider)) {
            AsyncData(value: final items) when items.isEmpty => [
              const Text('Nenhuma. Tudo o que você fez chegou ao servidor.'),
            ],
            AsyncData(value: final items) => [
              const Text(
                'O servidor tinha uma versão mais nova ou recusou a alteração. '
                'Os dados do aparelho já foram atualizados; refaça se ainda fizer sentido.',
              ),
              for (final n in items)
                Padding(
                  padding: const EdgeInsets.only(top: ConcreteSpacing.sm),
                  child: ConcreteBlock(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fmt.format(n.createdAt.toLocal()),
                          style: text.bodySmall,
                        ),
                        Text(n.message),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: ConcreteSpacing.sm),
              TextButton(
                onPressed: () =>
                    ref.read(syncControllerProvider.notifier).clearNotices(),
                child: const Text('Limpar avisos'),
              ),
            ],
            AsyncError() => [const Text('Não foi possível ler os avisos.')],
            _ => [const LoadingView()],
          },
        ],
      ),
    );
  }
}

/// Faixa no topo do app mobile: offline (com o que está na fila) e avisos de conflito.
class SyncBanner extends ConsumerWidget {
  const SyncBanner({super.key, required this.child, required this.onOpen});

  final Widget child;

  /// Abre `/sincronizacao`.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(syncControllerProvider);
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        if (!s.online)
          Material(
            child: InkWell(
              onTap: onOpen,
              child: SafeArea(
                bottom: false,
                child: OfflineBanner(pendingChanges: s.pending),
              ),
            ),
          ),
        if (s.notices > 0)
          Material(
            color: ConcreteColors.canary,
            child: InkWell(
              onTap: onOpen,
              child: SafeArea(
                bottom: false,
                top: s.online,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ConcreteSpacing.md,
                    vertical: ConcreteSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          s.notices == 1
                              ? '1 alteração não foi aplicada. Ver detalhes'
                              : '${s.notices} alterações não foram aplicadas. Ver detalhes',
                          style: text.bodySmall?.copyWith(
                            color: ConcreteColors.ink,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: ConcreteColors.ink,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: !s.online || s.notices > 0,
            child: child,
          ),
        ),
      ],
    );
  }
}
