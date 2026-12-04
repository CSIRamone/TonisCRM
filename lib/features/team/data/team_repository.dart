import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/team_view.dart';

/// Operações de equipe. Escritas exigem step-up no servidor (`step-up-required`).
class TeamRepository {
  TeamRepository(this._api);

  final ApiClient _api;

  Future<TeamView> fetch() async =>
      TeamView.fromJson(await _api.getJson('/v1/team'));

  Future<Invite> invite({
    required String email,
    required MemberRole role,
    required String idempotencyKey,
  }) async {
    final body = await _api.send(
      'POST',
      '/v1/invites',
      body: {'email': email, 'role': role.wire},
      idempotencyKey: idempotencyKey,
    );
    if (body == null) throw const UnexpectedResponse(204);
    return Invite.fromJson(body);
  }

  Future<void> revokeInvite(String inviteId) =>
      _api.send('DELETE', '/v1/invites/${Uri.encodeComponent(inviteId)}');

  Future<Member> changeRole(String memberId, MemberRole role) async {
    final body = await _api.send(
      'PATCH',
      '/v1/members/${Uri.encodeComponent(memberId)}',
      body: {'role': role.wire},
    );
    if (body == null) throw const UnexpectedResponse(204);
    return Member.fromJson(body);
  }

  Future<void> remove(String memberId) =>
      _api.send('DELETE', '/v1/members/${Uri.encodeComponent(memberId)}');
}
