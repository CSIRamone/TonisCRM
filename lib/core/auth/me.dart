import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/team/domain/team_view.dart' show MemberRole;
import '../network/api_exception.dart';
import '../network/network_providers.dart';
import '../sync/sync_controller.dart';
import '../session/session.dart';

part 'me.g.dart';

/// Quem está logado (`GET /v1/me`). O papel vem do banco; aqui só decide o que mostrar.
final class Me {
  const Me({
    required this.memberId,
    required this.organizationId,
    required this.organizationName,
    required this.displayName,
    required this.email,
    required this.role,
  });

  factory Me.fromJson(Map<String, dynamic> json) => Me(
    memberId: json['memberId'] as String,
    organizationId: json['organizationId'] as String,
    organizationName: json['organizationName'] as String,
    displayName: json['displayName'] as String,
    email: json['email'] as String,
    role: MemberRole.values.firstWhere(
      (r) => r.wire == json['role'],
      // Papel desconhecido vira o de menor privilégio.
      orElse: () => MemberRole.seller,
    ),
  );

  final String memberId;
  final String organizationId;
  final String organizationName;
  final String displayName;
  final String email;
  final MemberRole role;
}

@riverpod
Future<Me> me(Ref ref) async {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  try {
    final json = await ref.watch(apiClientProvider).getJson('/v1/me');
    // Cópia para o uso offline (nome, empresa e papel para as telas).
    await (await localForSession(ref))?.setMeta('me', jsonEncode(json));
    return Me.fromJson(json);
  } on NetworkFailure {
    final cached = await (await localForSession(ref))?.metaValue('me');
    if (cached == null) rethrow;
    return Me.fromJson(jsonDecode(cached) as Map<String, dynamic>);
  }
}
