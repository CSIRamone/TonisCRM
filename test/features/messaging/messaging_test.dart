import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/app_update/application/url_opener.dart';
import 'package:tonis_crm/features/customer/application/customer_providers.dart';
import 'package:tonis_crm/features/customer/domain/customer_models.dart';
import 'package:tonis_crm/features/messaging/application/messaging_providers.dart';
import 'package:tonis_crm/features/messaging/data/messaging_repository.dart';
import 'package:tonis_crm/features/messaging/domain/messaging_models.dart';
import 'package:tonis_crm/features/messaging/presentation/sequence_page.dart';
import 'package:tonis_crm/features/messaging/presentation/templates_page.dart';
import 'package:tonis_crm/features/messaging/presentation/whatsapp_flow.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../customer/customer_fakes.dart';
import '../fakes.dart';

class FakeMessagingRepository implements MessagingRepository {
  final List<MessageTemplate> store = [];
  final List<String> calls = [];
  final List<String> keys = [];
  final List<Object> failNext = [];

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  @override
  Future<List<MessageTemplate>> templates() async => [...store];

  @override
  Future<MessageTemplate> createTemplate(String name, String body) async {
    _maybeFail();
    calls.add('create $name');
    final t = MessageTemplate(
      templateId: 't${store.length + 1}',
      name: name,
      body: body,
      version: 1,
    );
    store.add(t);
    return t;
  }

  @override
  Future<MessageTemplate> updateTemplate(
    String id,
    String name,
    String body,
    int version,
  ) async {
    _maybeFail();
    calls.add('update $id $name v$version');
    final i = store.indexWhere((t) => t.templateId == id);
    return store[i] = store[i].copyWith(
      name: name,
      body: body,
      version: version + 1,
    );
  }

  @override
  Future<void> archiveTemplate(String id) async {
    _maybeFail();
    calls.add('archive $id');
    store.removeWhere((t) => t.templateId == id);
  }

  @override
  Future<ContactLogEntry> record({
    required String customerId,
    String? opportunityId,
    String? templateId,
    required String idempotencyKey,
  }) async {
    keys.add(idempotencyKey);
    _maybeFail();
    calls.add('record $customerId $opportunityId $templateId');
    return ContactLogEntry(
      logId: 'l${calls.length}',
      customerId: customerId,
      channel: 'WHATSAPP',
      templateId: templateId,
      actorId: 'me',
      createdAt: DateTime.utc(2026, 12, 6),
    );
  }

  @override
  Future<List<ContactLogEntry>> log(String customerId) async => const [];
}

class FakeOpener implements UrlOpener {
  final List<Uri> opened = [];
  bool result = true;

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return result;
  }
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  group('link e marcadores', () {
    test('número nacional ganha o 55; inválido não vira link', () {
      expect(
        whatsAppUri('11987654321', 'Olá, tudo bem?').toString(),
        'https://wa.me/5511987654321?text=Ol%C3%A1%2C+tudo+bem%3F',
      );
      expect(
        whatsAppUri('5511987654321', '').toString(),
        'https://wa.me/5511987654321',
      );
      expect(whatsAppUri('1234', 'x'), isNull);
    });

    test('marcadores; sem contato usa o nome do cliente', () {
      expect(
        Placeholders.fill(
          'Oi {contato}, sou {vendedor} da {empresa} ({cliente}).',
          customer: 'Padaria',
          seller: 'Bruno',
          company: 'Tonis',
        ),
        'Oi Padaria, sou Bruno da Tonis (Padaria).',
      );
    });
  });

  group('telas', () {
    late FakeMessagingRepository repo;
    late FakeOpener opener;
    late FakeCustomerRepository customers;

    setUp(() {
      repo = FakeMessagingRepository();
      opener = FakeOpener();
      customers = FakeCustomerRepository([
        customer(
          'c1',
          'Padaria São João',
          tags: ['vip'],
          contacts: const [
            CustomerContact(name: 'Maria', phone: '5511912345678'),
          ],
        ).copyWith(phone: '5511987654321'),
        customer(
          'c2',
          'Mercado Bom',
          tags: ['vip'],
        ).copyWith(phone: '5511955554444'),
        customer('c3', 'Sem Telefone', tags: ['vip']),
      ]);
    });

    Future<void> pump(
      WidgetTester tester, {
      required String location,
      MemberRole role = MemberRole.seller,
    }) async {
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(
            path: '/mensagens',
            builder: (_, _) => const TemplatesPage(),
            routes: [
              GoRoute(
                path: 'sequencia',
                builder: (_, _) => const SequencePage(),
              ),
            ],
          ),
          GoRoute(
            path: '/enviar',
            builder: (_, _) => Scaffold(
              body: Consumer(
                builder: (context, ref, _) => Center(
                  child: TextButton(
                    onPressed: () async => whatsAppToCustomer(
                      context,
                      ref,
                      await customers.get('c1'),
                      opportunityId: 'o1',
                    ),
                    child: const Text('Enviar'),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            messagingRepositoryProvider.overrideWithValue(repo),
            customerRepositoryProvider.overrideWithValue(customers),
            urlOpenerProvider.overrideWithValue(opener),
            sessionControllerProvider.overrideWith(() => SignedIn('bruno')),
            meProvider.overrideWith((ref) async => fakeMe('bruno', role)),
            authControllerProvider.overrideWith(FakeAuthController.new),
          ],
          child: MaterialApp.router(
            theme: ConcreteTheme.light(),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('vendedor só lê os modelos', (tester) async {
      repo.store.add(
        const MessageTemplate(
          templateId: 't1',
          name: 'Boas-vindas',
          body: 'Olá {contato}',
          version: 1,
        ),
      );
      await pump(tester, location: '/mensagens');
      expect(find.text('Boas-vindas'), findsOneWidget);
      expect(find.text('Novo modelo'), findsNothing);
      await tester.tap(find.text('Boas-vindas'));
      await tester.pumpAndSettle();
      expect(find.text('Editar modelo'), findsNothing);
    });

    testWidgets('gerente cria, edita e arquiva modelo', (tester) async {
      await pump(tester, location: '/mensagens', role: MemberRole.manager);
      expect(find.text('Nenhum modelo'), findsOneWidget);
      await tester.tap(find.text('Novo modelo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(
        find.text('Dê um nome ao modelo (2 a 80 caracteres).'),
        findsOneWidget,
      );
      await tester.enterText(find.widgetWithText(TextField, 'Nome'), 'Oferta');
      await tester.enterText(
        find.widgetWithText(TextField, 'Texto'),
        'Oi {contato}, novidades da {empresa}!',
      );
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['create Oferta']);
      expect(
        find.text('Oi {contato}, novidades da {empresa}!'),
        findsOneWidget,
      );

      await tester.tap(find.text('Oferta'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Nome'),
        'Oferta de dezembro',
      );
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.calls.last, 'update t1 Oferta de dezembro v1');

      await tester.tap(find.text('Oferta de dezembro'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arquivar'));
      await tester.pumpAndSettle();
      expect(repo.calls.last, 'archive t1');
      expect(find.text('Nenhum modelo'), findsOneWidget);
    });

    testWidgets('envio: escolhe o número e o modelo, abre e registra', (
      tester,
    ) async {
      repo.store.add(
        const MessageTemplate(
          templateId: 't1',
          name: 'Proposta',
          body: 'Oi {contato}, aqui é {vendedor}.',
          version: 1,
        ),
      );
      await pump(tester, location: '/enviar');
      await tester.tap(find.text('Enviar'));
      await tester.pumpAndSettle();
      expect(find.text('Mandar para qual número?'), findsOneWidget);
      await tester.tap(find.textContaining('Maria'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Proposta'));
      await tester.pumpAndSettle();
      expect(find.text('Oi Maria, aqui é Bruno.'), findsOneWidget);
      await tester.tap(find.text('Abrir WhatsApp'));
      await tester.pumpAndSettle();
      expect(
        opener.opened.single.toString(),
        'https://wa.me/5511912345678?text=Oi+Maria%2C+aqui+%C3%A9+Bruno.',
      );

      // Primeira tentativa falha; a segunda usa a mesma chave.
      repo.failNext.add(
        const ApiProblem(status: 503, code: 'server-busy', title: ''),
      );
      expect(find.text('Você enviou?'), findsOneWidget);
      await tester.tap(find.text('Sim, enviei'));
      await tester.pumpAndSettle();
      expect(find.text('Você enviou?'), findsOneWidget);
      await tester.tap(find.text('Sim, enviei'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['record c1 o1 t1']);
      expect(repo.keys, hasLength(2));
      expect(repo.keys.toSet(), hasLength(1));
      expect(find.text('Contato registrado.'), findsOneWidget);
    });

    testWidgets('envio: WhatsApp não abre, nada é registrado', (tester) async {
      opener.result = false;
      await pump(tester, location: '/enviar');
      await tester.tap(find.text('Enviar'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Padaria São João ·'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Abrir WhatsApp'));
      await tester.pumpAndSettle();
      expect(find.text('Não deu para abrir o WhatsApp.'), findsOneWidget);
      expect(find.text('Você enviou?'), findsNothing);
      expect(repo.calls, isEmpty);
    });

    testWidgets('sequência: um por vez, pula quem não tem telefone', (
      tester,
    ) async {
      repo.store.add(
        const MessageTemplate(
          templateId: 't1',
          name: 'Natal',
          body: 'Feliz Natal, {cliente}!',
          version: 1,
        ),
      );
      await pump(tester, location: '/mensagens/sequencia');
      await tester.tap(find.text('Começar'));
      await tester.pumpAndSettle();
      expect(find.text('Escolha o modelo.'), findsOneWidget);

      await tester.tap(find.byType(DropdownButtonFormField<MessageTemplate>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Natal').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Toda a carteira'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Etiqueta: vip (3)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Começar'));
      await tester.pumpAndSettle();

      expect(find.text('1 de 2'), findsOneWidget);
      expect(find.text('Feliz Natal, Padaria São João!'), findsOneWidget);
      await tester.tap(find.text('Abrir WhatsApp'));
      await tester.pumpAndSettle();
      expect(opener.opened.single.path, '/5511987654321');
      await tester.tap(find.text('Sim, enviei'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['record c1 null t1']);

      expect(find.text('2 de 2'), findsOneWidget);
      await tester.tap(find.text('Abrir WhatsApp'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Não, próximo'));
      await tester.pumpAndSettle();

      expect(find.text('Sequência encerrada'), findsOneWidget);
      expect(find.text('1 contatos registrados, 1 pulados.'), findsOneWidget);
      expect(
        find.text('1 sem telefone para WhatsApp ficaram de fora.'),
        findsOneWidget,
      );
      expect(repo.calls, hasLength(1));
    });
  });
}
