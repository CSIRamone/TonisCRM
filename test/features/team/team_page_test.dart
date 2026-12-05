import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/features/subscription/application/subscription_providers.dart';
import 'package:tonis_crm/features/subscription/domain/subscription_view.dart';
import 'package:tonis_crm/features/team/application/team_controller.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';
import 'package:tonis_crm/features/team/presentation/invite_dialog.dart';
import 'package:tonis_crm/features/team/presentation/team_page.dart';

import '../fakes.dart';

void main() {
  late FakeTeamRepository repo;
  late FakeAuthController auth;

  TeamView team({int limit = 5, List<Invite> invites = const []}) {
    final members = [
      member('dona', MemberRole.owner),
      member('alice', MemberRole.admin),
      member('bruno', MemberRole.seller),
    ];
    return TeamView(
      seats: Seats(used: members.length + invites.length, limit: limit),
      members: members,
      invites: invites,
    );
  }

  Future<void> pump(
    WidgetTester tester, {
    String me = 'dona',
    AccessMode access = AccessMode.full,
  }) async {
    await pumpPage(
      tester,
      const TeamPage(),
      overrides: [
        teamRepositoryProvider.overrideWithValue(repo),
        subscriptionRepositoryProvider.overrideWithValue(
          FakeSubscriptionRepository(
            SubscriptionView.neutral(
              accessMode: access,
              attentionRequired: false,
            ),
          ),
        ),
        sessionControllerProvider.overrideWith(() => SignedIn(me)),
        authControllerProvider.overrideWith(() => auth),
      ],
    );
  }

  Future<void> openInvite(WidgetTester tester) async {
    await tester.tap(find.text('Convidar'));
    await tester.pumpAndSettle();
  }

  setUp(() {
    repo = FakeTeamRepository(team());
    auth = FakeAuthController();
  });

  testWidgets('mostra vagas, membros e quem é você', (tester) async {
    await pump(tester);
    expect(find.text('3/5'), findsOneWidget);
    expect(find.text('Dona (você)'), findsOneWidget);
    expect(find.text('Administrador · alice@empresa.test'), findsOneWidget);
    // O responsável pela conta não tem menu de ações.
    expect(find.byTooltip('Ações para Dona'), findsNothing);
    expect(find.byTooltip('Ações para Alice'), findsOneWidget);
  });

  testWidgets('quem não é admin recebe a explicação do 403', (tester) async {
    repo.fetchError = const ApiProblem(
      status: 403,
      code: 'forbidden-role',
      title: '',
    );
    await pump(tester, me: 'bruno');
    expect(find.text('Só administradores gerenciam a equipe'), findsOneWidget);
  });

  testWidgets('convite enviado relê a equipe e ocupa vaga', (tester) async {
    await pump(tester);
    await openInvite(tester);
    await tester.enterText(find.byType(TextField), 'nova@empresa.test');
    await tester.tap(find.text('Gerente'));
    await tester.tap(find.text('Enviar convite'));
    await tester.pumpAndSettle();

    expect(repo.calls, ['invite nova@empresa.test MANAGER']);
    expect(
      find.text('Convite enviado para nova@empresa.test.'),
      findsOneWidget,
    );
    expect(find.text('4/5'), findsOneWidget);
    expect(find.text('nova@empresa.test'), findsOneWidget);
  });

  testWidgets('falha de rede: repetir reusa a chave; mudar o e-mail troca', (
    tester,
  ) async {
    repo.failNext.addAll([
      const NetworkFailure('timeout'),
      const NetworkFailure('timeout'),
    ]);
    await pump(tester);
    await openInvite(tester);
    await tester.enterText(find.byType(TextField), 'nova@empresa.test');

    await tester.tap(find.text('Enviar convite'));
    await tester.pumpAndSettle();
    expect(
      find.text('Sem conexão com o servidor. Tente de novo.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Enviar convite'));
    await tester.pumpAndSettle();
    expect(repo.inviteKeys[0], repo.inviteKeys[1]);

    await tester.enterText(find.byType(TextField), 'outra@empresa.test');
    await tester.tap(find.text('Enviar convite'));
    await tester.pumpAndSettle();
    expect(repo.inviteKeys[2], isNot(repo.inviteKeys[1]));
    expect(find.byType(InviteDialog), findsNothing);
  });

  testWidgets('erro do servidor aparece no formulário pelo código', (
    tester,
  ) async {
    repo.failNext.add(
      const ApiProblem(status: 409, code: 'already-member', title: 'x'),
    );
    await pump(tester);
    await openInvite(tester);
    await tester.enterText(find.byType(TextField), 'bruno@empresa.test');
    await tester.tap(find.text('Enviar convite'));
    await tester.pumpAndSettle();
    expect(find.text('Este e-mail já é de alguém da equipe.'), findsOneWidget);
  });

  testWidgets('e-mail inválido nem chega ao servidor', (tester) async {
    await pump(tester);
    await openInvite(tester);
    await tester.enterText(find.byType(TextField), 'sem-arroba');
    await tester.tap(find.text('Enviar convite'));
    await tester.pumpAndSettle();
    expect(find.text('Digite um e-mail válido.'), findsOneWidget);
    expect(repo.calls, isEmpty);
  });

  testWidgets('admin não pode convidar administrador', (tester) async {
    await pump(tester, me: 'alice');
    await openInvite(tester);
    expect(
      find.descendant(
        of: find.byType(InviteDialog),
        matching: find.text('Administrador'),
      ),
      findsNothing,
    );
  });

  testWidgets('sem vagas, o botão de convite fica desligado', (tester) async {
    repo = FakeTeamRepository(team(limit: 3));
    await pump(tester);
    expect(find.textContaining('Sem vagas livres'), findsOneWidget);
    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Convidar'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('assinatura sem escrita: aviso e só remoção', (tester) async {
    await pump(tester, access: AccessMode.readOnly);
    expect(find.textContaining('sem acesso de escrita'), findsOneWidget);
    await tester.tap(find.byTooltip('Ações para Bruno'));
    await tester.pumpAndSettle();
    expect(find.text('Alterar papel'), findsNothing);
    expect(find.text('Remover'), findsOneWidget);
  });

  testWidgets('remover pede confirmação e libera a vaga', (tester) async {
    await pump(tester);
    await tester.tap(find.byTooltip('Ações para Bruno'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remover'));
    await tester.pumpAndSettle();
    expect(find.text('Remover Bruno?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Remover'));
    await tester.pumpAndSettle();

    expect(repo.calls, ['remove bruno']);
    expect(find.text('Membro removido.'), findsOneWidget);
    expect(find.text('2/5'), findsOneWidget);
  });

  testWidgets('alterar papel e erro de step-up', (tester) async {
    repo.failNext.add(
      const ApiProblem(status: 401, code: 'step-up-required', title: ''),
    );
    await pump(tester);
    await tester.tap(find.byTooltip('Ações para Bruno'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Alterar papel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gerente'));
    await tester.pumpAndSettle();
    expect(find.text('Confirme sua identidade'), findsOneWidget);

    // Usa um código de recuperação no lugar do app autenticador.
    await tester.tap(find.text('Usar código de recuperação'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'abcde-12345',
    );
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();
    expect(auth.stepUps, ['recovery:abcde-12345']);
    expect(repo.calls, ['role bruno MANAGER', 'role bruno MANAGER']);
    expect(find.text('Papel alterado para Gerente.'), findsOneWidget);
    expect(find.text('Gerente · bruno@empresa.test'), findsOneWidget);
  });

  testWidgets('revogar convite', (tester) async {
    repo = FakeTeamRepository(
      team(
        invites: [
          Invite(
            inviteId: 'i1',
            email: 'pendente@empresa.test',
            role: MemberRole.seller,
            expiresAt: DateTime.parse('2026-12-11T10:00:00-03:00'),
          ),
        ],
      ),
    );
    await pump(tester);
    expect(find.text('Vendedor · expira em 11/12/2026'), findsOneWidget);
    await tester.tap(find.text('Revogar'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Revogar'));
    await tester.pumpAndSettle();
    expect(repo.calls, ['revoke i1']);
    expect(find.text('pendente@empresa.test'), findsNothing);
  });
}
