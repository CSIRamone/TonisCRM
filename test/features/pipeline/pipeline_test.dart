import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/customer/application/customer_providers.dart';
import 'package:tonis_crm/features/pipeline/application/pipeline_providers.dart';
import 'package:tonis_crm/features/pipeline/data/pipeline_repository.dart';
import 'package:tonis_crm/features/pipeline/domain/pipeline_models.dart';
import 'package:tonis_crm/features/pipeline/presentation/opportunity_detail_page.dart';
import 'package:tonis_crm/features/pipeline/presentation/opportunity_form_page.dart';
import 'package:tonis_crm/features/pipeline/presentation/pipeline_page.dart';
import 'package:tonis_crm/features/pipeline/presentation/stages_page.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../customer/customer_fakes.dart';
import '../fakes.dart';

/// Funil em memória. Só o necessário para as telas; regras e totais são do servidor.
class FakePipelineRepository implements PipelineRepository {
  FakePipelineRepository();

  List<PipelineStage> stageList = const [
    PipelineStage(stageId: 'st1', name: 'Prospecção', position: 0),
    PipelineStage(stageId: 'st2', name: 'Proposta', position: 1),
  ];
  final Map<String, Opportunity> store = {};
  final List<String> calls = [];
  final List<Object> bodies = [];
  final List<Object> failNext = [];

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  Opportunity seed(
    String id,
    String title, {
    String stageId = 'st1',
    int cents = 0,
    OpportunityStatus status = OpportunityStatus.open,
  }) => store[id] = Opportunity(
    opportunityId: id,
    customerId: 'c1',
    customerName: 'Padaria São João',
    ownerId: 'bruno',
    ownerName: 'Bruno',
    stageId: stageId,
    stageName: stageList.firstWhere((s) => s.stageId == stageId).name,
    title: title,
    estimated: Money.cents(cents),
    status: status,
    version: 1,
    createdAt: DateTime.utc(2026, 12, 4, 13),
    activities: [
      OpportunityActivity(
        activityId: 'a-$id',
        kind: ActivityKind.created,
        actorId: 'bruno',
        actorName: 'Bruno',
        createdAt: DateTime.utc(2026, 12, 4, 13),
      ),
    ],
  );

  OpportunitySummary _summary(Opportunity o) => OpportunitySummary(
    opportunityId: o.opportunityId,
    customerId: o.customerId,
    customerName: o.customerName,
    ownerId: o.ownerId,
    ownerName: o.ownerName,
    stageId: o.stageId,
    title: o.title,
    estimated: o.estimated,
    status: o.status,
    updatedAt: o.createdAt,
  );

  Opportunity _log(Opportunity o, ActivityKind kind, {String? body}) =>
      store[o.opportunityId] = o.copyWith(
        activities: [
          OpportunityActivity(
            activityId: 'a${o.activities.length}',
            kind: kind,
            body: body,
            actorId: 'me',
            actorName: 'Eu',
            createdAt: DateTime.utc(2026, 12, 4, 14),
          ),
          ...o.activities,
        ],
      );

  @override
  Future<List<PipelineStage>> stages() async => stageList;

  @override
  Future<List<PipelineStage>> replaceStages(
    List<({String? stageId, String name})> stages,
  ) async {
    _maybeFail();
    bodies.add([for (final s in stages) '${s.stageId}:${s.name}']);
    calls.add('replaceStages');
    return stageList = [
      for (final (i, s) in stages.indexed)
        PipelineStage(stageId: s.stageId ?? 'new$i', name: s.name, position: i),
    ];
  }

  @override
  Future<PipelineBoard> board({String? ownerId}) async => PipelineBoard(
    columns: [
      for (final s in stageList)
        () {
          final items = store.values
              .where(
                (o) =>
                    o.status == OpportunityStatus.open &&
                    o.stageId == s.stageId,
              )
              .map(_summary)
              .toList();
          return BoardColumn(
            stage: s,
            count: items.length,
            estimatedTotal: Money.cents(
              items.fold(0, (sum, o) => sum + o.estimated.cents),
            ),
            opportunities: items,
          );
        }(),
    ],
    truncated: false,
  );

  @override
  Future<OpportunityPage> list({
    OpportunityStatus? status,
    String? customerId,
    int offset = 0,
  }) async => OpportunityPage(
    items: [
      for (final o in store.values.where(
        (o) => status == null || o.status == status,
      ))
        _summary(o),
    ],
    hasMore: false,
  );

  @override
  Future<Opportunity> get(String id) async =>
      store[id] ??
      (throw const ApiProblem(
        status: 404,
        code: 'opportunity-not-found',
        title: '',
      ));

  @override
  Future<Opportunity> create(
    OpportunityDraft draft, {
    required String idempotencyKey,
  }) async {
    _maybeFail();
    bodies.add(draft.toJson());
    calls.add('create');
    return seed(
      'o${store.length + 1}',
      draft.title,
      stageId: draft.stageId ?? 'st1',
      cents: draft.estimatedCents,
    );
  }

  @override
  Future<Opportunity> update(
    String id,
    OpportunityDraft draft,
    int version,
  ) async {
    _maybeFail();
    bodies.add(draft.toJson(version: version));
    calls.add('update $id');
    return store[id] = store[id]!.copyWith(
      title: draft.title,
      version: version + 1,
    );
  }

  @override
  Future<Opportunity> move(String id, String stageId) async {
    calls.add('move $id $stageId');
    _maybeFail();
    final s = stageList.firstWhere((s) => s.stageId == stageId);
    return _log(
      store[id]!.copyWith(stageId: stageId, stageName: s.name),
      ActivityKind.stageChanged,
    );
  }

  @override
  Future<Opportunity> win(String id) async {
    calls.add('win $id');
    _maybeFail();
    return _log(
      store[id]!.copyWith(status: OpportunityStatus.won),
      ActivityKind.won,
    );
  }

  @override
  Future<Opportunity> lose(String id, LostReason reason, String? note) async {
    calls.add('lose $id ${reason.wire} $note');
    _maybeFail();
    return _log(
      store[id]!.copyWith(
        status: OpportunityStatus.lost,
        lostReason: reason,
        lostNote: note,
      ),
      ActivityKind.lost,
    );
  }

  @override
  Future<Opportunity> reopen(String id) async {
    calls.add('reopen $id');
    _maybeFail();
    return _log(
      store[id]!.copyWith(
        status: OpportunityStatus.open,
        lostReason: null,
        lostNote: null,
      ),
      ActivityKind.reopened,
    );
  }

  @override
  Future<Opportunity> addActivity(
    String id,
    ActivityKind kind,
    String body,
  ) async {
    calls.add('activity $id ${kind.wire} $body');
    _maybeFail();
    return _log(store[id]!, kind, body: body);
  }
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  group('modelos', () {
    test('rascunho manda a data sem hora e não manda etapa vazia', () {
      expect(
        OpportunityDraft(
          customerId: 'c1',
          title: 'Renovação',
          estimatedCents: 150000,
          expectedCloseDate: DateTime(2027, 1, 15),
        ).toJson(version: 2),
        {
          'customerId': 'c1',
          'title': 'Renovação',
          'estimatedCents': 150000,
          'expectedCloseDate': '2027-01-15',
          'version': 2,
        },
      );
    });

    test('lê a oportunidade do contrato, com histórico e motivo', () {
      final o = Opportunity.fromJson({
        'opportunityId': 'o1',
        'customerId': 'c1',
        'customerName': 'Padaria',
        'ownerId': 'm1',
        'ownerName': 'Bruno',
        'stageId': 's1',
        'stageName': 'Proposta',
        'title': 'Contrato',
        'estimated': {'amountCents': 150000, 'currency': 'BRL'},
        'expectedCloseDate': '2027-01-15',
        'status': 'LOST',
        'lostReason': 'NO_BUDGET',
        'version': 3,
        'createdAt': '2026-12-04T13:00:00Z',
        'updatedAt': '2026-12-04T14:00:00Z',
        'activities': [
          {
            'activityId': 'a1',
            'kind': 'STAGE_CHANGED',
            'redacted': false,
            'fromStageName': 'Prospecção',
            'toStageName': 'Proposta',
            'actorId': 'm1',
            'createdAt': '2026-12-04T13:30:00Z',
          },
          {
            'activityId': 'a2',
            'kind': 'NOTE',
            'redacted': true,
            'actorId': 'm1',
            'createdAt': '2026-12-04T13:00:00Z',
          },
        ],
      });
      expect(o.status, OpportunityStatus.lost);
      expect(o.lostReason, LostReason.noBudget);
      expect(o.expectedCloseDate, DateTime(2027, 1, 15));
      expect(o.activities.first.kind, ActivityKind.stageChanged);
      expect(o.activities.last.redacted, isTrue);
      expect(o.activities.last.body, isNull);
    });
  });

  group('telas', () {
    late FakePipelineRepository repo;

    setUp(() => repo = FakePipelineRepository());

    Future<void> pump(
      WidgetTester tester, {
      required String location,
      MemberRole role = MemberRole.owner,
    }) async {
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(
            path: '/funil',
            builder: (_, _) => const PipelinePage(),
            routes: [
              GoRoute(
                path: 'nova',
                builder: (_, _) => const OpportunityFormPage(),
              ),
              GoRoute(path: 'etapas', builder: (_, _) => const StagesPage()),
              GoRoute(
                path: ':id',
                builder: (_, s) => OpportunityDetailPage(
                  opportunityId: s.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: 'editar',
                    builder: (_, s) => OpportunityEditPage(
                      opportunityId: s.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            pipelineRepositoryProvider.overrideWithValue(repo),
            customerRepositoryProvider.overrideWithValue(
              FakeCustomerRepository([customer('c1', 'Padaria São João')]),
            ),
            sessionControllerProvider.overrideWith(() => SignedIn('me')),
            meProvider.overrideWith((ref) async => fakeMe('me', role)),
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

    testWidgets('quadro agrupa por etapa e move pelo menu', (tester) async {
      repo.seed('o1', 'Renovação', cents: 150000);
      repo.seed('o2', 'Expansão', cents: 50000);
      await pump(tester, location: '/funil');
      expect(find.text('Etapas'), findsOneWidget);
      expect(
        find.text('2 · ${const Money.cents(200000).format()}'),
        findsOneWidget,
      );
      expect(find.text('Bruno'), findsNWidgets(2));

      await tester.tap(find.byTooltip('Mover Renovação'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mover para Proposta'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['move o1 st2']);
      expect(find.text('Movida para Proposta.'), findsOneWidget);
      expect(
        find.text('1 · ${const Money.cents(150000).format()}'),
        findsOneWidget,
      );
    });

    testWidgets('vendedor não configura etapas nem vê o responsável', (
      tester,
    ) async {
      repo.seed('o1', 'Renovação');
      await pump(tester, location: '/funil', role: MemberRole.seller);
      expect(find.text('Etapas'), findsNothing);
      expect(find.text('Bruno'), findsNothing);
    });

    testWidgets('ganhas e perdidas aparecem em lista', (tester) async {
      repo.seed('o1', 'Renovação', status: OpportunityStatus.won);
      repo.seed('o2', 'Expansão', status: OpportunityStatus.lost);
      await pump(tester, location: '/funil');
      await tester.tap(find.text('Ganhas'));
      await tester.pumpAndSettle();
      expect(find.text('Renovação'), findsOneWidget);
      expect(find.text('Expansão'), findsNothing);
    });

    testWidgets('nova oportunidade exige cliente e manda a previsão', (
      tester,
    ) async {
      await pump(tester, location: '/funil/nova');
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(find.text('Escolha o cliente.'), findsOneWidget);

      await tester.tap(find.text('Escolher cliente'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Padaria São João'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Título'),
        'Renovação 2027',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Valor estimado'),
        '1.500',
      );
      await tester.tap(find.text('Prospecção'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Proposta').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();

      expect(repo.bodies.single, {
        'customerId': 'c1',
        'title': 'Renovação 2027',
        'estimatedCents': 150000,
        'stageId': 'st2',
      });
      expect(find.text('Oportunidade'), findsOneWidget);
      expect(find.text('Renovação 2027'), findsOneWidget);
    });

    testWidgets('perder exige motivo; "outro" exige explicação', (
      tester,
    ) async {
      repo.seed('o1', 'Renovação');
      await pump(tester, location: '/funil/o1');
      await tester.tap(find.text('Perdeu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Marcar como perdida'));
      await tester.pumpAndSettle();
      expect(find.text('Escolha o motivo.'), findsOneWidget);
      await tester.tap(find.text('Outro'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Marcar como perdida'));
      await tester.pumpAndSettle();
      expect(find.text('Explique o motivo.'), findsOneWidget);
      await tester.tap(find.text('Preço'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Marcar como perdida'));
      await tester.pumpAndSettle();

      expect(repo.calls, ['lose o1 PRICE null']);
      expect(find.text('Motivo da perda: Preço'), findsOneWidget);
      expect(find.text('Reabrir'), findsOneWidget);
      expect(find.text('Ganhou'), findsNothing);

      await tester.tap(find.text('Reabrir'));
      await tester.pumpAndSettle();
      expect(repo.calls.last, 'reopen o1');
      expect(find.text('Ganhou'), findsOneWidget);
    });

    testWidgets('registra atividade e mostra no histórico', (tester) async {
      repo.seed('o1', 'Renovação');
      await pump(tester, location: '/funil/o1');
      await tester.tap(find.text('Registrar'));
      await tester.pumpAndSettle();
      expect(find.text('Descreva a atividade.'), findsOneWidget);

      await tester.tap(find.text('Visita'));
      await tester.enterText(
        find.widgetWithText(TextField, 'O que aconteceu'),
        'Visitou a loja',
      );
      await tester.tap(find.text('Registrar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['activity o1 VISIT Visitou a loja']);
      expect(find.text('Visitou a loja'), findsOneWidget);
      expect(find.text('Oportunidade criada'), findsOneWidget);
    });

    testWidgets('ganhar mostra o resultado; erro do servidor vira aviso', (
      tester,
    ) async {
      repo.seed('o1', 'Renovação');
      repo.failNext.add(
        const ApiProblem(status: 409, code: 'opportunity-closed', title: ''),
      );
      await pump(tester, location: '/funil/o1');
      await tester.tap(find.text('Ganhou'));
      await tester.pumpAndSettle();
      expect(find.textContaining('já foi ganha ou perdida'), findsOneWidget);
      await tester.tap(find.text('Ganhou'));
      await tester.pumpAndSettle();
      // O aviso de sucesso fica na fila atrás do de erro.
      expect(repo.calls, ['win o1', 'win o1']);
      expect(find.textContaining('GANHA'), findsOneWidget);
      expect(find.text('Reabrir'), findsOneWidget);
    });

    testWidgets('etapas: nome repetido não sai; nova etapa vai no fim', (
      tester,
    ) async {
      await pump(tester, location: '/funil/etapas');
      await tester.tap(find.text('Adicionar etapa'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('stage-2')), 'Proposta');
      await tester.tap(find.text('Salvar etapas'));
      await tester.pumpAndSettle();
      expect(
        find.text('Cada etapa precisa de um nome diferente.'),
        findsOneWidget,
      );
      expect(repo.calls, isEmpty);

      await tester.enterText(
        find.byKey(const ValueKey('stage-2')),
        'Negociação',
      );
      await tester.tap(find.byTooltip('Subir').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salvar etapas'));
      await tester.pumpAndSettle();
      expect(repo.bodies.single, [
        'st1:Prospecção',
        'null:Negociação',
        'st2:Proposta',
      ]);
    });
  });
}
