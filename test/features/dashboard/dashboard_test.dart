import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/dashboard/application/dashboard_providers.dart';
import 'package:tonis_crm/features/dashboard/data/dashboard_repository.dart';
import 'package:tonis_crm/features/dashboard/domain/dashboard_models.dart';
import 'package:tonis_crm/features/dashboard/presentation/dashboard_page.dart';
import 'package:tonis_crm/features/dashboard/presentation/goals_page.dart';

import '../fakes.dart';

const _m = Money.cents;

Dashboard _dashboard({
  DashboardScope scope = DashboardScope.self,
  bool goals = true,
  int achieved = 140000,
}) => Dashboard(
  month: '2026-12',
  scope: scope,
  sales: SalesTotal(count: 2, amount: _m(achieved)),
  previousMonth: const SalesTotal(count: 1, amount: Money.cents(100000)),
  opportunitiesClosed: const ClosedOpportunities(
    wonCount: 1,
    wonEstimated: Money.cents(150000),
    lostCount: 1,
    lostEstimated: Money.cents(25000),
  ),
  openByStage: const [
    StageLoad(
      stageId: 's1',
      name: 'Proposta',
      count: 3,
      estimated: Money.cents(400000),
    ),
  ],
  commission: const CommissionTotals(
    pending: Money.cents(9000),
    approved: Money.cents(2500),
  ),
  goalsEnabled: goals,
  goal: goals
      ? GoalProgress(
          target: const Money.cents(200000),
          achieved: _m(achieved),
          percent: achieved * 100 ~/ 200000,
        )
      : null,
  ranking: [
    const RankEntry(
      position: 1,
      memberId: 'carla',
      name: 'Carla',
      count: 1,
      amount: Money.cents(200000),
    ),
    RankEntry(
      position: 2,
      memberId: 'bruno',
      name: 'Bruno',
      count: 2,
      amount: _m(achieved),
      target: goals ? const Money.cents(200000) : null,
      percent: goals ? 70 : null,
    ),
  ],
);

class FakeDashboardRepository implements DashboardRepository {
  Dashboard board = _dashboard();
  Goals goalsValue = const Goals(
    month: '2026-12',
    enabled: true,
    editable: true,
    goals: [
      MemberGoal(
        memberId: 'bruno',
        name: 'Bruno',
        role: 'SELLER',
        target: Money.cents(200000),
        achieved: Money.cents(140000),
        percent: 70,
        version: 1,
      ),
      MemberGoal(
        memberId: 'carla',
        name: 'Carla',
        role: 'SELLER',
        achieved: Money.cents(0),
        version: 0,
      ),
    ],
  );
  final List<String> calls = [];
  final List<Object> failNext = [];

  @override
  Future<Dashboard> dashboard(Month month) async {
    calls.add('dashboard ${month.wire}');
    return board;
  }

  @override
  Future<Goals> goals(Month month) async {
    calls.add('goals ${month.wire}');
    return goalsValue;
  }

  @override
  Future<MemberGoal> setGoal(
    Month month,
    String memberId,
    int? targetCents,
  ) async {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
    calls.add('set ${month.wire} $memberId $targetCents');
    final g = goalsValue.goals.firstWhere((x) => x.memberId == memberId);
    final updated = g.copyWith(
      target: targetCents == null ? null : Money.cents(targetCents),
    );
    goalsValue = goalsValue.copyWith(
      goals: [
        for (final x in goalsValue.goals) x.memberId == memberId ? updated : x,
      ],
    );
    return updated;
  }
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  test('mês: navegação e formato do contrato', () {
    expect(const Month(2026, 12).shift(1).wire, '2027-01');
    expect(const Month(2026, 1).shift(-1).wire, '2025-12');
    expect(Month.parse('2026-03'), const Month(2026, 3));
  });

  late FakeDashboardRepository repo;
  setUp(() => repo = FakeDashboardRepository());

  Future<void> pump(WidgetTester tester, String location) async {
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: '/painel',
          builder: (_, _) => const DashboardPage(),
          routes: [
            GoRoute(path: 'metas', builder: (_, _) => const GoalsPage()),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          dashboardRepositoryProvider.overrideWithValue(repo),
          dashboardNowProvider.overrideWithValue(
            () => DateTime(2026, 12, 6, 10),
          ),
          sessionControllerProvider.overrideWith(() => SignedIn('bruno')),
        ],
        child: MaterialApp.router(
          theme: ConcreteTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('vendedor: os próprios números, meta e ranking', (tester) async {
    await pump(tester, '/painel');
    expect(find.text('Dezembro de 2026'), findsOneWidget);
    expect(find.text('Seus números'), findsOneWidget);
    expect(find.textContaining('+40% sobre o mês anterior'), findsOneWidget);
    expect(
      find.text('70% de ${const Money.cents(200000).format()}'),
      findsOneWidget,
    );
    expect(
      find.text('Faltam ${const Money.cents(60000).format()}.'),
      findsOneWidget,
    );
    // Mês anterior e volta.
    await tester.tap(find.byTooltip('Mês anterior'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('dashboard 2026-11'));
    expect(find.text('Novembro de 2026'), findsOneWidget);
    await tester.tap(find.text('Mês atual'));
    await tester.pumpAndSettle();
    expect(find.text('Dezembro de 2026'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Carla'), 200);
    expect(find.text('1º'), findsOneWidget);
    expect(find.textContaining('70% da meta'), findsOneWidget);
  });

  testWidgets('metas desligadas: sem bloco nem atalho', (tester) async {
    repo.board = _dashboard(goals: false, scope: DashboardScope.org);
    await pump(tester, '/painel');
    expect(find.text('Números da equipe'), findsOneWidget);
    expect(find.text('Metas'), findsNothing);
    expect(find.textContaining('META'), findsNothing);
  });

  testWidgets('meta batida', (tester) async {
    repo.board = _dashboard(achieved: 250000);
    await pump(tester, '/painel');
    expect(find.text('Meta batida.'), findsOneWidget);
  });

  testWidgets('gerente define e tira meta; erro do servidor aparece', (
    tester,
  ) async {
    await pump(tester, '/painel/metas');
    expect(find.textContaining('Sem meta'), findsOneWidget);
    await tester.tap(find.text('Carla'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'abc');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Informe um valor maior que zero.'), findsOneWidget);

    repo.failNext.add(
      const ApiProblem(status: 409, code: 'goals-disabled', title: ''),
    );
    await tester.enterText(find.byType(TextField), '50.000,00');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Metas desligadas'), findsOneWidget);

    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('set 2026-12 carla 5000000'));
    expect(find.text('Meta salva.'), findsOneWidget);

    await tester.tap(find.text('Bruno'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tirar meta'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('set 2026-12 bruno null'));
  });

  testWidgets('vendedor (não editável): só vê', (tester) async {
    repo.goalsValue = repo.goalsValue.copyWith(
      editable: false,
      goals: [repo.goalsValue.goals.first],
    );
    await pump(tester, '/painel/metas');
    await tester.tap(find.text('Bruno'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.textContaining('Gerente e admin definem'), findsOneWidget);
  });
}
