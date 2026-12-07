import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../domain/onboarding.dart';

part 'onboarding_providers.g.dart';

@riverpod
Future<Onboarding> onboarding(Ref ref) async {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return Onboarding.fromJson(
    await ref.watch(apiClientProvider).getJson('/v1/onboarding'),
  );
}

/// "Ocultar" vale até fechar o app (a lista some sozinha quando tudo estiver feito).
@Riverpod(keepAlive: true)
class OnboardingDismissed extends _$OnboardingDismissed {
  @override
  bool build() => false;

  void dismiss() => state = true;
}
