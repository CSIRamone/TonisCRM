import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/customer/application/customer_providers.dart';
import 'package:tonis_crm/features/customer/domain/customer_models.dart';
import 'package:tonis_crm/features/customer/presentation/customer_detail_page.dart';
import 'package:tonis_crm/features/customer/presentation/customer_form_page.dart';
import 'package:tonis_crm/features/customer/presentation/customers_page.dart';
import 'package:tonis_crm/features/customer/presentation/import_customers_page.dart';
import 'package:tonis_crm/features/team/application/team_controller.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../fakes.dart';
import 'customer_fakes.dart';

void main() {
  late FakeCustomerRepository repo;
  late FakeAuthController auth;
  PickedCsv? picked;

  setUp(() {
    repo = FakeCustomerRepository([
      customer(
        'c1',
        'Padaria São João',
        document: '11222333000181',
        tags: ['vip'],
        city: 'São Paulo',
        contacts: const [CustomerContact(name: 'Maria', role: 'Compras')],
      ),
      customer('c2', 'Ana Souza', kind: CustomerKind.person, ownerId: 'bruno'),
    ]);
    auth = FakeAuthController();
    picked = null;
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = '/clientes',
    MemberRole role = MemberRole.owner,
  }) async {
    tester.view.physicalSize = const Size(900, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: '/clientes',
          builder: (_, _) => const CustomersPage(),
          routes: [
            GoRoute(path: 'novo', builder: (_, _) => const CustomerFormPage()),
            GoRoute(
              path: 'importar',
              builder: (_, _) => const ImportCustomersPage(),
            ),
            GoRoute(
              path: ':id',
              builder: (_, s) =>
                  CustomerDetailPage(customerId: s.pathParameters['id']!),
              routes: [
                GoRoute(
                  path: 'editar',
                  builder: (_, s) =>
                      CustomerEditPage(customerId: s.pathParameters['id']!),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    final members = [
      member('me', MemberRole.owner),
      member('bruno', MemberRole.seller),
    ];
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          customerRepositoryProvider.overrideWithValue(repo),
          sessionControllerProvider.overrideWith(() => SignedIn('me')),
          meProvider.overrideWith((ref) async => fakeMe('me', role)),
          authControllerProvider.overrideWith(() => auth),
          teamRepositoryProvider.overrideWithValue(
            FakeTeamRepository(
              TeamView(
                seats: const Seats(used: 2, limit: 5),
                members: members,
                invites: const [],
              ),
            ),
          ),
          csvPickerProvider.overrideWithValue(() async => picked),
        ],
        child: MaterialApp.router(
          theme: ConcreteTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  group('lista', () {
    testWidgets('admin vê todas as carteiras com o responsável', (
      tester,
    ) async {
      await pump(tester);
      expect(find.text('Padaria São João'), findsOneWidget);
      expect(find.text('11.222.333/0001-81 · São Paulo/SP'), findsOneWidget);
      expect(find.text('Responsável: Você'), findsOneWidget);
      expect(find.text('Responsável: Bruno'), findsOneWidget);
      expect(find.text('vip (1)'), findsOneWidget);
    });

    testWidgets('vendedor não vê o responsável nem transferir', (tester) async {
      await pump(tester, role: MemberRole.seller);
      expect(find.textContaining('Responsável'), findsNothing);
      await tester.tap(find.byTooltip('Mais ações'));
      await tester.pumpAndSettle();
      expect(find.text('Importar planilha'), findsOneWidget);
      expect(find.text('Transferir carteira'), findsNothing);
    });

    testWidgets('busca espera a digitação e filtra por etiqueta', (
      tester,
    ) async {
      await pump(tester);
      await tester.enterText(find.byType(TextField), 'pada');
      await tester.pump(const Duration(milliseconds: 100));
      expect(repo.queries.last.search, '');
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(repo.queries.last.search, 'pada');
      expect(find.text('Ana Souza'), findsNothing);

      await tester.enterText(find.byType(TextField), '');
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('vip (1)'));
      await tester.pumpAndSettle();
      expect(repo.queries.last.tag, 'vip');
      expect(find.text('Ana Souza'), findsNothing);
    });

    testWidgets('carrega mais páginas', (tester) async {
      repo.pageSize = 1;
      await pump(tester);
      expect(find.text('Ana Souza'), findsNothing);
      await tester.tap(find.text('Carregar mais'));
      await tester.pumpAndSettle();
      expect(find.text('Ana Souza'), findsOneWidget);
      expect(find.text('Carregar mais'), findsNothing);
    });

    testWidgets('transferir carteira pede MFA e relê a lista', (tester) async {
      repo.failNext.add(
        const ApiProblem(status: 401, code: 'step-up-required', title: ''),
      );
      await pump(tester);
      await tester.tap(find.byTooltip('Mais ações'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Transferir carteira'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButtonFormField<String>).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bruno').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButtonFormField<String>).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Me').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Transferir'));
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
      expect(repo.calls, ['transfer bruno me', 'transfer bruno me']);
      expect(find.text('1 cliente transferido.'), findsOneWidget);
      expect(find.text('Responsável: Bruno'), findsNothing);
    });
  });

  group('formulário', () {
    testWidgets('CPF inválido não chega ao servidor; válido cadastra', (
      tester,
    ) async {
      final router = await pump(tester, location: '/clientes/novo');
      await tester.tap(find.text('Pessoa física'));
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, 'Nome'), 'Ana');
      await tester.enterText(
        find.widgetWithText(TextField, 'CPF'),
        '529.982.247-24',
      );
      await tester.tap(find.text('Cadastrar'));
      await tester.pumpAndSettle();
      expect(find.text('CPF inválido.'), findsOneWidget);
      expect(repo.calls, isEmpty);

      await tester.enterText(
        find.widgetWithText(TextField, 'CPF'),
        '529.982.247-25',
      );
      await tester.tap(find.text('Adicionar contato'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Nome do contato'),
        'Mãe',
      );
      await tester.tap(find.text('Cadastrar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['create PERSON Ana 529.982.247-25']);
      expect(repo.customers.last.contacts.single.name, 'Mãe');
      expect(router.state.uri.path, '/clientes/c3');
      expect(find.text('Cliente cadastrado.'), findsOneWidget);
    });

    testWidgets('falha de rede: repetir usa a mesma chave; mudar troca', (
      tester,
    ) async {
      repo.failNext
        ..add(const NetworkFailure('connection'))
        ..add(
          const ApiProblem(
            status: 409,
            code: 'document-already-registered',
            title: '',
          ),
        );
      await pump(tester, location: '/clientes/novo');
      await tester.enterText(
        find.widgetWithText(TextField, 'Razão social'),
        'Empresa X',
      );
      await tester.tap(find.text('Cadastrar'));
      await tester.pumpAndSettle();
      expect(
        find.text('Sem conexão com o servidor. Tente de novo.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Cadastrar'));
      await tester.pumpAndSettle();
      expect(repo.createKeys[0], repo.createKeys[1]);
      expect(
        find.text('Já existe um cliente com este CPF/CNPJ.'),
        findsOneWidget,
      );

      await tester.enterText(
        find.widgetWithText(TextField, 'Razão social'),
        'Empresa Y',
      );
      await tester.tap(find.text('Cadastrar'));
      await tester.pumpAndSettle();
      expect(repo.createKeys[2], isNot(repo.createKeys[1]));
    });

    testWidgets('edição em conflito de versão oferece recarregar', (
      tester,
    ) async {
      repo.failNext.add(
        const ApiProblem(status: 409, code: 'version-conflict', title: ''),
      );
      await pump(tester, location: '/clientes/c1/editar');
      expect(find.text('Editar cliente'), findsOneWidget);
      expect(find.text('11.222.333/0001-81'), findsOneWidget);
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['update c1 v1 Padaria São João']);
      expect(find.text('Recarregar o cliente'), findsOneWidget);
    });
  });

  group('detalhe', () {
    testWidgets('mostra dados e contatos; vendedor não vê LGPD', (
      tester,
    ) async {
      await pump(tester, location: '/clientes/c1', role: MemberRole.seller);
      expect(find.text('Padaria São João'), findsOneWidget);
      expect(find.text('Maria · Compras'), findsOneWidget);
      await tester.tap(find.byTooltip('Mais ações'));
      await tester.pumpAndSettle();
      expect(find.text('Arquivar'), findsOneWidget);
      expect(find.text('Exportar dados (LGPD)'), findsNothing);
      expect(find.text('Trocar responsável'), findsNothing);

      await tester.tap(find.text('Arquivar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['archive c1']);
      expect(
        find.text('Arquivado: não aparece na lista principal.'),
        findsOneWidget,
      );
    });

    testWidgets('admin anonimiza só depois de confirmar', (tester) async {
      await pump(tester, location: '/clientes/c1');
      await tester.tap(find.byTooltip('Mais ações'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Anonimizar (LGPD)'));
      await tester.pumpAndSettle();
      final confirm = find.widgetWithText(FilledButton, 'Anonimizar');
      expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
      await tester.tap(find.text('Entendo que não dá para desfazer'));
      await tester.pumpAndSettle();
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(repo.calls, ['anonymize c1']);
      expect(find.text('Cliente anonimizado'), findsOneWidget);
      expect(find.byTooltip('Editar'), findsNothing);
    });

    testWidgets('admin exporta os dados do titular', (tester) async {
      await pump(tester, location: '/clientes/c1');
      await tester.tap(find.byTooltip('Mais ações'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Exportar dados (LGPD)'));
      await tester.pumpAndSettle();
      expect(find.text('Dados do titular'), findsOneWidget);
      expect(find.textContaining('"name": "Padaria São João"'), findsOneWidget);
    });
  });

  group('importação', () {
    testWidgets('valida antes; com erro, mostra linhas; sem erro, importa', (
      tester,
    ) async {
      var valid = false;
      repo.onImport = (csv, dryRun) => valid
          ? ImportResult(
              dryRun: dryRun,
              valid: 2,
              created: dryRun ? 0 : 2,
              errors: const [],
            )
          : ImportResult(
              dryRun: dryRun,
              valid: 1,
              created: 0,
              errors: const [ImportError(3, 'document-invalid')],
            );
      await pump(tester, location: '/clientes/importar');

      picked = const PickedCsv('clientes.csv', 'nome\nA\nB\n');
      await tester.tap(find.text('Escolher arquivo'));
      await tester.pumpAndSettle();
      expect(find.text('clientes.csv'), findsOneWidget);
      expect(find.text('Linha 3: CPF/CNPJ inválido.'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);

      valid = true;
      await tester.tap(find.text('Escolher outro'));
      await tester.pumpAndSettle();
      expect(find.text('2 clientes prontos para importar.'), findsOneWidget);
      await tester.tap(find.text('Importar 2 clientes'));
      await tester.pumpAndSettle();
      expect(repo.calls, [
        'import dryRun=true key=false',
        'import dryRun=true key=false',
        'import dryRun=false key=true',
      ]);
    });
  });
}
