import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/subscription/data/subscription_repository.dart';
import 'package:tonis_crm/features/subscription/domain/plan_offer.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/team/data/team_repository.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

class SignedIn extends SessionController {
  SignedIn(this.memberId);

  final String memberId;

  @override
  Session? build() => Session(accessToken: 't', memberId: memberId);
}

class FakeSubscriptionRepository implements SubscriptionRepository {
  FakeSubscriptionRepository(this.view, {this.offers = const []});

  SubscriptionView view;
  List<PlanOffer> offers;
  int planCalls = 0;

  @override
  Future<SubscriptionView> current() async => view;

  @override
  Future<List<PlanOffer>> plans() async {
    planCalls++;
    return offers;
  }
}

/// Repositório de equipe em memória. [failNext] faz a próxima escrita lançar.
class FakeTeamRepository implements TeamRepository {
  FakeTeamRepository(this.team);

  TeamView team;
  Object? fetchError;
  final List<Object> failNext = [];
  final List<String> calls = [];
  final List<String> inviteKeys = [];

  @override
  Future<TeamView> fetch() async {
    if (fetchError != null) throw fetchError!;
    return team;
  }

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  @override
  Future<Invite> invite({
    required String email,
    required MemberRole role,
    required String idempotencyKey,
  }) async {
    calls.add('invite $email ${role.wire}');
    inviteKeys.add(idempotencyKey);
    _maybeFail();
    final invite = Invite(
      inviteId: 'inv-${team.invites.length}',
      email: email,
      role: role,
      expiresAt: DateTime.utc(2026, 12, 11, 13),
    );
    team = team.copyWith(
      invites: [...team.invites, invite],
      seats: team.seats.copyWith(used: team.seats.used + 1),
    );
    return invite;
  }

  @override
  Future<void> revokeInvite(String inviteId) async {
    calls.add('revoke $inviteId');
    _maybeFail();
    team = team.copyWith(
      invites: team.invites.where((i) => i.inviteId != inviteId).toList(),
      seats: team.seats.copyWith(used: team.seats.used - 1),
    );
  }

  @override
  Future<Member> changeRole(String memberId, MemberRole role) async {
    calls.add('role $memberId ${role.wire}');
    _maybeFail();
    final m = team.members.firstWhere((m) => m.memberId == memberId);
    final updated = m.copyWith(role: role);
    team = team.copyWith(
      members: [
        for (final x in team.members) x.memberId == memberId ? updated : x,
      ],
    );
    return updated;
  }

  @override
  Future<void> remove(String memberId) async {
    calls.add('remove $memberId');
    _maybeFail();
    team = team.copyWith(
      members: team.members.where((m) => m.memberId != memberId).toList(),
      seats: team.seats.copyWith(used: team.seats.used - 1),
    );
  }
}

Member member(String id, MemberRole role) => Member(
  memberId: id,
  email: '$id@empresa.test',
  displayName: id[0].toUpperCase() + id.substring(1),
  role: role,
);

Future<void> pumpPage(
  WidgetTester tester,
  Widget page, {
  required List<Override> overrides,
}) async {
  tester.view.physicalSize = const Size(900, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: overrides,
      child: MaterialApp(theme: ConcreteTheme.light(), home: page),
    ),
  );
  await tester.pumpAndSettle();
}
