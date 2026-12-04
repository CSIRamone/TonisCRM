import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../data/subscription_repository.dart';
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
