import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/auth/me.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../team/domain/team_view.dart';
import '../data/pipeline_repository.dart';
import '../domain/pipeline_models.dart';

part 'pipeline_providers.g.dart';

@Riverpod(keepAlive: true)
PipelineRepository pipelineRepository(Ref ref) =>
    PipelineRepository(ref.watch(apiClientProvider));

/// Quem está vendo. Só para esconder ações que seriam negadas: o servidor decide.
final class PipelineViewer {
  const PipelineViewer({required this.memberId, required this.role});

  final String memberId;
  final MemberRole role;

  bool get canConfigureStages => role.isAdmin;

  /// Vendedor vê só o próprio funil; o quadro dele não mostra o responsável.
  bool get seesEveryone => role != MemberRole.seller;
}

@riverpod
Future<PipelineViewer> pipelineViewer(Ref ref) async {
  final me = await ref.watch(meProvider.future);
  return PipelineViewer(memberId: me.memberId, role: me.role);
}

@riverpod
Future<PipelineBoard> pipelineBoard(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(pipelineRepositoryProvider).board();
}

@riverpod
Future<List<PipelineStage>> pipelineStages(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(pipelineRepositoryProvider).stages();
}

/// Ganhas e perdidas (a lista ao lado do quadro).
@riverpod
Future<OpportunityPage> closedOpportunities(Ref ref, OpportunityStatus status) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(pipelineRepositoryProvider).list(status: status);
}

@riverpod
Future<Opportunity> opportunityDetail(Ref ref, String opportunityId) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(pipelineRepositoryProvider).get(opportunityId);
}

/// Depois de uma escrita: relê o quadro, as listas e (se houver) a oportunidade.
void refreshPipeline(WidgetRef ref, {String? opportunityId}) {
  ref.invalidate(pipelineBoardProvider);
  ref.invalidate(closedOpportunitiesProvider);
  if (opportunityId != null) {
    ref.invalidate(opportunityDetailProvider(opportunityId));
  }
}
