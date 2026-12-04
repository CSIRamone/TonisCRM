// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Seats _$SeatsFromJson(Map<String, dynamic> json) => _Seats(
  used: (json['used'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
);

Map<String, dynamic> _$SeatsToJson(_Seats instance) => <String, dynamic>{
  'used': instance.used,
  'limit': instance.limit,
};

_Member _$MemberFromJson(Map<String, dynamic> json) => _Member(
  memberId: json['memberId'] as String,
  email: json['email'] as String,
  displayName: json['displayName'] as String,
  role: $enumDecode(
    _$MemberRoleEnumMap,
    json['role'],
    unknownValue: MemberRole.seller,
  ),
);

Map<String, dynamic> _$MemberToJson(_Member instance) => <String, dynamic>{
  'memberId': instance.memberId,
  'email': instance.email,
  'displayName': instance.displayName,
  'role': _$MemberRoleEnumMap[instance.role]!,
};

const _$MemberRoleEnumMap = {
  MemberRole.owner: 'ORG_OWNER',
  MemberRole.admin: 'ORG_ADMIN',
  MemberRole.manager: 'MANAGER',
  MemberRole.seller: 'SELLER',
};

_Invite _$InviteFromJson(Map<String, dynamic> json) => _Invite(
  inviteId: json['inviteId'] as String,
  email: json['email'] as String,
  role: $enumDecode(
    _$MemberRoleEnumMap,
    json['role'],
    unknownValue: MemberRole.seller,
  ),
  expiresAt: DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$InviteToJson(_Invite instance) => <String, dynamic>{
  'inviteId': instance.inviteId,
  'email': instance.email,
  'role': _$MemberRoleEnumMap[instance.role]!,
  'expiresAt': instance.expiresAt.toIso8601String(),
};

_TeamView _$TeamViewFromJson(Map<String, dynamic> json) => _TeamView(
  seats: Seats.fromJson(json['seats'] as Map<String, dynamic>),
  members: (json['members'] as List<dynamic>)
      .map((e) => Member.fromJson(e as Map<String, dynamic>))
      .toList(),
  invites: (json['invites'] as List<dynamic>)
      .map((e) => Invite.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TeamViewToJson(_TeamView instance) => <String, dynamic>{
  'seats': instance.seats,
  'members': instance.members,
  'invites': instance.invites,
};
