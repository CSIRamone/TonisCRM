import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/features/commission/application/commission_providers.dart';
import 'package:tonis_crm/features/commission/domain/commission_models.dart';
import 'package:tonis_crm/features/commission/presentation/commissions_page.dart';
import 'package:tonis_crm/features/commission/presentation/settings_page.dart';
import 'package:tonis_crm/features/team/application/team_controller.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../fakes.dart';

const _forbidden = ApiProblem(status: 403, code: 'forbidden-role', title: '');

void main() {
  late FakeCommissionRepository repo;
  late FakeTeamRepository team;
  late FakeAuthController auth;

  setUp(() {
    auth = FakeAuthController();
    repo = FakeCommissionRepository(
      current: const OrgSettings(
        version: 1,
        segment: Segment.b2b,
        commissionBase: CommissionBase.gross,
        defaultCommissionBps: 0,
        goalsEnabled: false,
      ),
    );
    final members = [
      member('dona', MemberRole.owner),
      member('alice', MemberRole.admin),
      member('gil', MemberRole.manager),
      member('bruno', MemberRole.seller),
    ];
    team = FakeTeamRepository(
      TeamView(
        seats: Seats(used: members.length, limit: 5),
        members: members,
        invites: const [],
      ),
    );
  });

  /// `me` admin: equipe responde. Gerente: equipe 403, regras ok. Vendedor: ambos 403.
  Future<void> pump(WidgetTester tester, Widget page, {String me = 'dona'}) {
    final role = team.team.members.firstWhere((m) => m.memberId == me).role;
    if (!role.isAdmin) team.fetchError = _forbidden;
    if (role == MemberRole.seller) repo.rulesError = _forbidden;
    return pumpPage(
      tester,
      page,
      overrides: [
        commissionRepositoryProvider.overrideWithValue(repo),
        teamRepositoryProvider.overrideWithValue(team),
        sessionControllerProvider.overrideWith(() => SignedIn(me)),
        meProvider.overrideWith((ref) async => fakeMe(me, role)),
        authControllerProvider.overrideWith(() => auth),
      ],
    );
  }

  group('configurações', () {
    testWidgets('admin salva uma nova versão', (tester) async {
      await pump(tester, const SettingsPage());
      expect(find.text('Versão 1'), findsOneWidget);

      await tester.tap(find.text('Ambos'));
      await tester.tap(find.text('Valor com desconto'));
      await tester.enterText(find.byType(TextField), '2,5');
      await tester.tap(find.text('Metas de vendas'));
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();

      expect(repo.calls, ['settings BOTH NET_OF_DISCOUNT 250 true']);
      expect(find.text('Configurações salvas.'), findsOneWidget);
      expect(find.text('Versão 2'), findsOneWidget);
    });

    testWidgets('taxa inválida não chega ao servidor', (tester) async {
      await pump(tester, const SettingsPage());
      await tester.enterText(find.byType(TextField), '101');
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.calls, isEmpty);
      expect(find.text('Informe de 0 a 100, ex. 5 ou 2,5.'), findsOneWidget);
    });

    testWidgets('sem MFA recente, pede o código e repete o salvamento', (
      tester,
    ) async {
      repo.failNext.add(
        const ApiProblem(status: 401, code: 'step-up-required', title: ''),
      );
      await pump(tester, const SettingsPage());
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(find.text('Confirme sua identidade'), findsOneWidget);

      // Código errado: o diálogo continua aberto com o erro.
      auth.stepUpError = const ApiProblem(
        status: 401,
        code: 'mfa-invalid',
        title: '',
      );
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        '000000',
      );
      await tester.tap(find.text('Confirmar'));
      await tester.pumpAndSettle();
      expect(find.text('Confirme sua identidade'), findsOneWidget);

      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        '123456',
      );
      await tester.tap(find.text('Confirmar'));
      await tester.pumpAndSettle();
      expect(auth.stepUps, ['000000', '123456']);
      expect(find.text('Confirme sua identidade'), findsNothing);
      expect(repo.calls, hasLength(2));
      expect(find.text('Configurações salvas.'), findsOneWidget);
    });

    testWidgets('cancelar o pedido de MFA mostra o erro original', (
      tester,
    ) async {
      repo.failNext.add(
        const ApiProblem(status: 401, code: 'step-up-required', title: ''),
      );
      await pump(tester, const SettingsPage());
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(auth.stepUps, isEmpty);
      expect(repo.calls, hasLength(1));
      expect(find.textContaining('código MFA'), findsOneWidget);
    });

    testWidgets('vendedor só lê e não vê as regras', (tester) async {
      await pump(tester, const SettingsPage(), me: 'bruno');
      expect(
        find.text('Só administradores alteram as configurações.'),
        findsOneWidget,
      );
      expect(find.text('Salvar'), findsNothing);
      expect(find.text('Regras por vendedor e cliente'), findsNothing);
    });

    testWidgets('admin define a taxa de um vendedor', (tester) async {
      await pump(tester, const SettingsPage());
      expect(find.text('Nenhuma regra: vale o padrão.'), findsOneWidget);
      await tester.ensureVisible(find.text('Definir taxa de vendedor'));
      await tester.tap(find.text('Definir taxa de vendedor'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bruno').last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        '7',
      );
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Salvar'),
        ),
      );
      await tester.pumpAndSettle();

      expect(repo.calls, ['rule seller bruno 700']);
      expect(find.text('Bruno'), findsOneWidget);
      expect(find.textContaining('7% · desde'), findsOneWidget);
    });

    testWidgets('gerente vê as regras, mas não edita', (tester) async {
      repo.ruleList = [
        CommissionRule(
          scope: RuleScope.seller,
          targetId: 'bruno',
          rateBps: 700,
          since: DateTime.utc(2026, 12, 1, 13),
        ),
      ];
      await pump(tester, const SettingsPage(), me: 'gil');
      expect(find.text('Regras por vendedor e cliente'), findsOneWidget);
      expect(find.textContaining('7% · desde'), findsOneWidget);
      expect(find.byTooltip('Remover regra'), findsNothing);
      expect(find.text('Definir taxa de vendedor'), findsNothing);
    });
  });

  group('comissões', () {
    testWidgets('gerente aprova a de um vendedor', (tester) async {
      repo.entries = [commissionEntry('c1', seller: 'bruno')];
      await pump(tester, const CommissionsPage(), me: 'gil');
      expect(find.text('PENDENTE'), findsOneWidget);
      expect(find.text(const Money.cents(4500).format()), findsOneWidget);

      await tester.tap(find.text('Aprovar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['approve c1']);
      expect(find.text('APROVADA'), findsOneWidget);
      expect(find.text('Aprovar'), findsNothing);
    });

    testWidgets('vendedor vê a própria sem ações', (tester) async {
      repo.entries = [commissionEntry('c1', seller: 'bruno')];
      await pump(tester, const CommissionsPage(), me: 'bruno');
      expect(find.text('Você'), findsOneWidget);
      expect(find.text('Aprovar'), findsNothing);
      expect(find.text('Recusar'), findsNothing);
    });

    testWidgets('autoaprovação pede confirmação', (tester) async {
      repo.entries = [commissionEntry('c1', seller: 'dona')];
      await pump(tester, const CommissionsPage());
      await tester.tap(find.text('Aprovar'));
      await tester.pumpAndSettle();
      expect(find.text('Aprovar a própria comissão?'), findsOneWidget);
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(repo.calls, isEmpty);
    });

    testWidgets('2ª aprovação: quem deu a 1ª não vê o botão; outro admin vê', (
      tester,
    ) async {
      repo.entries = [
        commissionEntry(
          'c1',
          seller: 'alice',
          status: CommissionStatus.awaitingSecondApproval,
          firstApprovedBy: 'alice',
          selfApproval: true,
        ),
      ];
      await pump(tester, const CommissionsPage(), me: 'alice');
      expect(find.text('AGUARDA 2ª APROVAÇÃO'), findsOneWidget);
      expect(find.text('Aprovar'), findsNothing);
      expect(find.text('Recusar'), findsOneWidget);
    });

    testWidgets('outro admin dá a 2ª aprovação', (tester) async {
      repo.entries = [
        commissionEntry(
          'c1',
          seller: 'alice',
          status: CommissionStatus.awaitingSecondApproval,
          firstApprovedBy: 'alice',
          selfApproval: true,
        ),
      ];
      await pump(tester, const CommissionsPage());
      expect(find.text('Alice'), findsOneWidget);
      await tester.tap(find.text('Aprovar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['approve c1']);
    });

    testWidgets('recusa exige motivo', (tester) async {
      repo.entries = [commissionEntry('c1', seller: 'bruno')];
      await pump(tester, const CommissionsPage(), me: 'gil');
      await tester.tap(find.text('Recusar'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Recusar'),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Escreva o motivo (5 a 500 caracteres).'),
        findsOneWidget,
      );

      await tester.enterText(find.byType(TextField), 'Venda cancelada');
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Recusar'),
        ),
      );
      await tester.pumpAndSettle();
      expect(repo.calls, ['reject c1 Venda cancelada']);
      expect(find.text('Motivo: Venda cancelada'), findsOneWidget);
    });

    testWidgets('filtro relê pelo estado', (tester) async {
      repo.entries = [
        commissionEntry('c1', seller: 'bruno'),
        commissionEntry(
          'c2',
          seller: 'bruno',
          status: CommissionStatus.approved,
        ),
      ];
      await pump(tester, const CommissionsPage(), me: 'gil');
      expect(find.text('Aprovar'), findsOneWidget);
      await tester.tap(find.text('Aprovadas'));
      await tester.pumpAndSettle();
      expect(find.text('Aprovar'), findsNothing);
      expect(find.text('APROVADA'), findsOneWidget);
    });
  });
}
