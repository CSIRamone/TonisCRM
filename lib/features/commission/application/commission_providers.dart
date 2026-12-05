import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../team/application/team_controller.dart';
import '../../team/domain/team_view.dart';
import '../data/commission_repository.dart';
import '../domain/commission_models.dart';

part 'commission_providers.g.dart';

@Riverpod(keepAlive: true)
CommissionRepository commissionRepository(Ref ref) =>
    CommissionRepository(ref.watch(apiClientProvider));

/// Quem está vendo as telas de comissão. Só para esconder ações que seriam negadas: o
/// servidor decide (papel lido do banco a cada requisição).
final class CommissionViewer {
  const CommissionViewer({
    required this.memberId,
    required this.role,
    this.members = const [],
  });

  final String memberId;
  final MemberRole role;

  /// Equipe (só admins recebem); vazia para gerentes e vendedores.
  final List<Member> members;

  bool get isAdmin => role.isAdmin;

  bool get seesRules => role != MemberRole.seller;

  String nameOf(String memberId) {
    if (memberId == this.memberId) return 'Você';
    return members
            .where((m) => m.memberId == memberId)
            .firstOrNull
            ?.displayName ??
        'Vendedor';
  }
}

/// O papel não vem em nenhum endpoint de leitura comum: a equipe só responde a admins e as
/// regras só a gerentes e admins. O 403 de cada um diz o papel.
@riverpod
Future<CommissionViewer> commissionViewer(Ref ref) async {
  final session = ref.watch(sessionControllerProvider);
  if (session == null) {
    throw const ApiProblem(status: 401, code: 'unauthenticated', title: '');
  }
  try {
    final team = await ref.watch(teamControllerProvider.future);
    final me = team.members
        .where((m) => m.memberId == session.memberId)
        .firstOrNull;
    return CommissionViewer(
      memberId: session.memberId,
      role: me?.role ?? MemberRole.seller,
      members: team.members,
    );
  } on ApiProblem catch (e) {
    if (e.code != 'forbidden-role') rethrow;
  }
  try {
    await ref.watch(commissionRulesControllerProvider.future);
    return CommissionViewer(
      memberId: session.memberId,
      role: MemberRole.manager,
    );
  } on ApiProblem catch (e) {
    if (e.code != 'forbidden-role') rethrow;
    return CommissionViewer(
      memberId: session.memberId,
      role: MemberRole.seller,
    );
  }
}

@riverpod
class SettingsController extends _$SettingsController {
  @override
  Future<OrgSettings> build() {
    ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
    return ref.watch(commissionRepositoryProvider).settings();
  }

  Future<OrgSettings> save({
    required Segment segment,
    required CommissionBase commissionBase,
    required int defaultCommissionBps,
    required bool goalsEnabled,
  }) async {
    final updated = await ref
        .read(commissionRepositoryProvider)
        .updateSettings(
          segment: segment,
          commissionBase: commissionBase,
          defaultCommissionBps: defaultCommissionBps,
          goalsEnabled: goalsEnabled,
        );
    if (ref.mounted) state = AsyncData(updated);
    return updated;
  }
}

@riverpod
class CommissionRulesController extends _$CommissionRulesController {
  @override
  Future<List<CommissionRule>> build() {
    ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
    return ref.watch(commissionRepositoryProvider).rules();
  }

  Future<void> setRule(RuleScope scope, String targetId, int rateBps) async {
    await ref
        .read(commissionRepositoryProvider)
        .setRule(scope, targetId, rateBps);
    await _refresh();
  }

  Future<void> removeRule(RuleScope scope, String targetId) async {
    await ref.read(commissionRepositoryProvider).removeRule(scope, targetId);
    await _refresh();
  }

  Future<void> _refresh() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future;
  }
}

/// Filtro da lista de comissões (`null` = todas).
@riverpod
class CommissionFilter extends _$CommissionFilter {
  @override
  CommissionStatus? build() => null;

  void select(CommissionStatus? status) => state = status;
}

@riverpod
class CommissionsController extends _$CommissionsController {
  @override
  Future<List<CommissionEntry>> build() {
    ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
    final status = ref.watch(commissionFilterProvider);
    return ref.watch(commissionRepositoryProvider).commissions(status: status);
  }

  Future<CommissionEntry> approve(String commissionId) async {
    final entry = await ref
        .read(commissionRepositoryProvider)
        .approve(commissionId);
    await _refresh();
    return entry;
  }

  Future<CommissionEntry> reject(String commissionId, String reason) async {
    final entry = await ref
        .read(commissionRepositoryProvider)
        .reject(commissionId, reason);
    await _refresh();
    return entry;
  }

  Future<void> _refresh() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future;
  }
}

/// Espelho da regra de aprovação do servidor (ApprovalPolicy).
abstract final class ApprovalRules {
  static bool canApprove(CommissionViewer viewer, CommissionEntry e) {
    if (viewer.role == MemberRole.seller) return false;
    return switch (e.status) {
      CommissionStatus.pending => true,
      CommissionStatus.awaitingSecondApproval =>
        viewer.isAdmin &&
            e.sellerId != viewer.memberId &&
            e.firstApprovedBy != viewer.memberId,
      _ => false,
    };
  }

  static bool canReject(CommissionViewer viewer, CommissionEntry e) =>
      viewer.role != MemberRole.seller &&
      (e.status == CommissionStatus.pending ||
          e.status == CommissionStatus.awaitingSecondApproval);

  /// Aprovar a própria: avisa antes que é autoaprovação (sinalizada na auditoria).
  static bool isSelf(CommissionViewer viewer, CommissionEntry e) =>
      e.sellerId == viewer.memberId;

  static const reasonMin = 5;
  static const reasonMax = 500;

  static bool validReason(String reason) {
    final r = reason.trim();
    return r.length >= reasonMin && r.length <= reasonMax;
  }
}
