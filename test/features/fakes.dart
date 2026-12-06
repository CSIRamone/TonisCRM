import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/commission/data/commission_repository.dart';
import 'package:tonis_crm/features/commission/domain/commission_models.dart';
import 'package:tonis_crm/features/subscription/data/subscription_repository.dart';
import 'package:tonis_crm/features/subscription/domain/plan_change.dart';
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

  /// Chamadas de escrita (`cancel REASON`, `resume`).
  final List<String> calls = [];

  /// Erros lançados pelas próximas escritas, em ordem (ex. step-up).
  final List<Object> failNext = [];

  @override
  Future<SubscriptionView> cancel(CancelReason reason) async {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
    calls.add('cancel ${reason.wire}');
    final current = view as AdminSubscriptionView;
    view = current.copyWith(cancelAtPeriodEnd: true);
    return view;
  }

  @override
  Future<SubscriptionView> resume() async {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
    calls.add('resume');
    view = (view as AdminSubscriptionView).copyWith(cancelAtPeriodEnd: false);
    return view;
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

/// Repositório de configurações e comissões em memória.
class FakeCommissionRepository implements CommissionRepository {
  FakeCommissionRepository({
    required this.current,
    this.ruleList = const [],
    this.entries = const [],
  });

  OrgSettings current;
  List<CommissionRule> ruleList;
  List<CommissionEntry> entries;
  Object? rulesError;
  final List<Object> failNext = [];
  final List<String> calls = [];

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  @override
  Future<OrgSettings> settings() async => current;

  @override
  Future<OrgSettings> updateSettings({
    required Segment segment,
    required CommissionBase commissionBase,
    required int defaultCommissionBps,
    required bool goalsEnabled,
  }) async {
    calls.add(
      'settings ${segment.wire} ${commissionBase.wire} $defaultCommissionBps $goalsEnabled',
    );
    _maybeFail();
    return current = current.copyWith(
      version: current.version + 1,
      segment: segment,
      commissionBase: commissionBase,
      defaultCommissionBps: defaultCommissionBps,
      goalsEnabled: goalsEnabled,
    );
  }

  @override
  Future<List<CommissionRule>> rules() async {
    if (rulesError != null) throw rulesError!;
    return ruleList;
  }

  @override
  Future<CommissionRule> setRule(
    RuleScope scope,
    String targetId,
    int rateBps,
  ) async {
    calls.add('rule ${scope.path} $targetId $rateBps');
    _maybeFail();
    final rule = CommissionRule(
      scope: scope,
      targetId: targetId,
      rateBps: rateBps,
      since: DateTime.utc(2026, 12, 5, 13),
    );
    ruleList = [
      ...ruleList.where((r) => r.scope != scope || r.targetId != targetId),
      rule,
    ];
    return rule;
  }

  @override
  Future<void> removeRule(RuleScope scope, String targetId) async {
    calls.add('remove-rule ${scope.path} $targetId');
    _maybeFail();
    ruleList = ruleList
        .where((r) => r.scope != scope || r.targetId != targetId)
        .toList();
  }

  @override
  Future<List<CommissionEntry>> commissions({CommissionStatus? status}) async =>
      entries.where((e) => status == null || e.status == status).toList();

  CommissionEntry _update(
    String id,
    CommissionEntry Function(CommissionEntry) f,
  ) {
    final updated = f(entries.firstWhere((e) => e.commissionId == id));
    entries = [for (final e in entries) e.commissionId == id ? updated : e];
    return updated;
  }

  @override
  Future<CommissionEntry> approve(String commissionId) async {
    calls.add('approve $commissionId');
    _maybeFail();
    return _update(
      commissionId,
      (e) => e.copyWith(status: CommissionStatus.approved),
    );
  }

  @override
  Future<CommissionEntry> reject(String commissionId, String reason) async {
    calls.add('reject $commissionId $reason');
    _maybeFail();
    return _update(
      commissionId,
      (e) =>
          e.copyWith(status: CommissionStatus.rejected, rejectReason: reason),
    );
  }
}

CommissionEntry commissionEntry(
  String id, {
  required String seller,
  CommissionStatus status = CommissionStatus.pending,
  String? firstApprovedBy,
  bool selfApproval = false,
}) => CommissionEntry(
  commissionId: id,
  saleId: 'sale-$id',
  sellerId: seller,
  closedAt: DateTime.utc(2026, 12, 4, 15),
  itemsGross: const Money.cents(100000),
  discount: const Money.cents(10000),
  freight: const Money.cents(5000),
  taxes: Money.zero,
  commissionBase: CommissionBase.netOfDiscount,
  base: const Money.cents(90000),
  ruleSource: RuleSource.standard,
  rateBps: 500,
  commission: const Money.cents(4500),
  status: status,
  selfApproval: selfApproval,
  firstApprovedBy: firstApprovedBy,
);

/// Login já feito; registra os step-ups pedidos. [stepUpError] faz o próximo falhar.
class FakeAuthController extends AuthController {
  final List<String> stepUps = [];
  Object? stepUpError;

  @override
  AuthStatus build() => AuthStatus.signedIn;

  @override
  Future<void> stepUp({String? code, String? recoveryCode}) async {
    stepUps.add(code ?? 'recovery:$recoveryCode');
    final error = stepUpError;
    stepUpError = null;
    if (error != null) throw error;
  }

  @override
  Future<void> logout() async => state = AuthStatus.signedOut;
}

Me fakeMe(String id, MemberRole role) => Me(
  memberId: id,
  organizationId: 'org',
  organizationName: 'Empresa',
  displayName: id[0].toUpperCase() + id.substring(1),
  email: '$id@empresa.test',
  role: role,
);
