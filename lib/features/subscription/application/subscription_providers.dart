import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../data/subscription_repository.dart';
import '../domain/plan_change.dart';
import '../domain/plan_offer.dart';
import '../domain/subscription_view.dart';

part 'subscription_providers.g.dart';

@Riverpod(keepAlive: true)
SubscriptionRepository subscriptionRepository(Ref ref) =>
    SubscriptionRepository(ref.watch(apiClientProvider));

/// Assinatura da empresa da sessão. Refeita quando a sessão muda.
@riverpod
Future<SubscriptionView> subscriptionView(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(subscriptionRepositoryProvider).current();
}

/// Planos à venda. Só é lido dentro de código protegido por `kBillingUiCompiled`.
@riverpod
Future<List<PlanOffer>> planOffers(Ref ref) =>
    ref.watch(subscriptionRepositoryProvider).plans();

/// Cancelar e retomar. O servidor decide (titular, step-up, estado); aqui só chama e relê.
@riverpod
class SubscriptionActions extends _$SubscriptionActions {
  @override
  bool build() => false; // true enquanto há uma chamada em andamento.

  Future<void> cancel(CancelReason reason) =>
      _run(() => ref.read(subscriptionRepositoryProvider).cancel(reason));

  Future<void> resume() =>
      _run(() => ref.read(subscriptionRepositoryProvider).resume());

  Future<void> _run(Future<SubscriptionView> Function() action) async {
    state = true;
    try {
      await action();
      ref.invalidate(subscriptionViewProvider);
    } finally {
      if (ref.mounted) state = false;
    }
  }
}
