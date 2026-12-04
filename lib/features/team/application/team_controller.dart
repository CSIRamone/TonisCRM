import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../subscription/application/subscription_providers.dart';
import '../data/team_repository.dart';
import '../domain/team_view.dart';

part 'team_controller.g.dart';

@Riverpod(keepAlive: true)
TeamRepository teamRepository(Ref ref) =>
    TeamRepository(ref.watch(apiClientProvider));

/// Equipe da empresa. As ações lançam [ApiException] para a tela mostrar a mensagem;
/// depois de cada sucesso, a lista e as vagas são relidas do servidor.
@riverpod
class TeamController extends _$TeamController {
  @override
  Future<TeamView> build() {
    ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
    return ref.watch(teamRepositoryProvider).fetch();
  }

  TeamRepository get _repo => ref.read(teamRepositoryProvider);

  Future<Invite> invite({
    required String email,
    required MemberRole role,
    required String idempotencyKey,
  }) async {
    final invite = await _repo.invite(
      email: email,
      role: role,
      idempotencyKey: idempotencyKey,
    );
    await _refresh();
    return invite;
  }

  Future<void> revokeInvite(String inviteId) async {
    await _repo.revokeInvite(inviteId);
    await _refresh();
  }

  Future<void> changeRole(String memberId, MemberRole role) async {
    await _repo.changeRole(memberId, role);
    await _refresh();
  }

  Future<void> remove(String memberId) async {
    await _repo.remove(memberId);
    await _refresh();
  }

  Future<void> _refresh() async {
    // A assinatura mostra as vagas: também fica desatualizada.
    ref.invalidate(subscriptionViewProvider);
    ref.invalidateSelf();
    await future;
  }
}

/// Espelho das regras do servidor, só para esconder ações que seriam negadas.
/// O servidor continua decidindo (papel lido do banco a cada requisição).
abstract final class TeamRules {
  static bool canManage(Member actor, Member target) {
    if (target.role == MemberRole.owner || !actor.role.isAdmin) return false;
    if (target.role == MemberRole.admin) {
      return actor.role == MemberRole.owner ||
          actor.memberId == target.memberId;
    }
    return true;
  }

  /// Papéis que [actor] pode dar a [target] (sem o atual).
  static List<MemberRole> assignableRoles(Member actor, Member target) {
    if (!canManage(actor, target)) return const [];
    final self = actor.memberId == target.memberId;
    return [
      if (actor.role == MemberRole.owner) MemberRole.admin,
      MemberRole.manager,
      MemberRole.seller,
    ].where((r) => r != target.role && !(self && r.isAdmin)).toList();
  }

  static List<MemberRole> invitableRoles(Member? actor) => [
    if (actor?.role == MemberRole.owner) MemberRole.admin,
    MemberRole.manager,
    MemberRole.seller,
  ];
}
