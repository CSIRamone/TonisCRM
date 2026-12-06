import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/auth/me.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../team/domain/team_view.dart';
import '../data/messaging_repository.dart';
import '../domain/messaging_models.dart';

part 'messaging_providers.g.dart';

@Riverpod(keepAlive: true)
MessagingRepository messagingRepository(Ref ref) =>
    MessagingRepository(ref.watch(apiClientProvider));

@riverpod
Future<List<MessageTemplate>> messageTemplates(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(messagingRepositoryProvider).templates();
}

@riverpod
Future<List<ContactLogEntry>> contactLog(Ref ref, String customerId) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(messagingRepositoryProvider).log(customerId);
}

/// Quem envia: nome dele e da empresa (marcadores) e se mantém os modelos.
final class MessagingViewer {
  const MessagingViewer({
    required this.sellerName,
    required this.companyName,
    required this.role,
  });

  final String sellerName;
  final String companyName;
  final MemberRole role;

  bool get managesTemplates => role != MemberRole.seller;
}

@riverpod
Future<MessagingViewer> messagingViewer(Ref ref) async {
  final me = await ref.watch(meProvider.future);
  return MessagingViewer(
    sellerName: me.displayName,
    companyName: me.organizationName,
    role: me.role,
  );
}
