import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_view.freezed.dart';
part 'team_view.g.dart';

enum MemberRole {
  @JsonValue('ORG_OWNER')
  owner('Responsável pela conta'),
  @JsonValue('ORG_ADMIN')
  admin('Administrador'),
  @JsonValue('MANAGER')
  manager('Gerente'),
  @JsonValue('SELLER')
  seller('Vendedor');

  const MemberRole(this.label);

  final String label;

  String get wire => switch (this) {
    owner => 'ORG_OWNER',
    admin => 'ORG_ADMIN',
    manager => 'MANAGER',
    seller => 'SELLER',
  };

  bool get isAdmin => this == owner || this == admin;
}

/// Vagas = membros ativos + convites pendentes.
@freezed
abstract class Seats with _$Seats {
  const Seats._();

  const factory Seats({required int used, required int limit}) = _Seats;

  factory Seats.fromJson(Map<String, dynamic> json) => _$SeatsFromJson(json);

  bool get full => used >= limit;
}

@freezed
abstract class Member with _$Member {
  const factory Member({
    required String memberId,
    required String email,
    required String displayName,
    // Papel desconhecido vira o de menor privilégio.
    @JsonKey(unknownEnumValue: MemberRole.seller) required MemberRole role,
  }) = _Member;

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
}

@freezed
abstract class Invite with _$Invite {
  const factory Invite({
    required String inviteId,
    required String email,
    @JsonKey(unknownEnumValue: MemberRole.seller) required MemberRole role,
    required DateTime expiresAt,
  }) = _Invite;

  factory Invite.fromJson(Map<String, dynamic> json) => _$InviteFromJson(json);
}

@freezed
abstract class TeamView with _$TeamView {
  const factory TeamView({
    required Seats seats,
    required List<Member> members,
    required List<Invite> invites,
  }) = _TeamView;

  factory TeamView.fromJson(Map<String, dynamic> json) =>
      _$TeamViewFromJson(json);
}
