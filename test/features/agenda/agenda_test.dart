import 'dart:async';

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
import 'package:tonis_crm/features/agenda/application/agenda_providers.dart';
import 'package:tonis_crm/features/agenda/data/agenda_repository.dart';
import 'package:tonis_crm/features/agenda/domain/agenda_models.dart';
import 'package:tonis_crm/features/agenda/presentation/agenda_detail_page.dart';
import 'package:tonis_crm/features/agenda/presentation/agenda_form_page.dart';
import 'package:tonis_crm/features/agenda/presentation/agenda_page.dart';
import 'package:tonis_crm/features/customer/application/customer_providers.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../customer/customer_fakes.dart';
import '../fakes.dart';

/// "Agora" das telas: 04/12/2026 10:00 (horário local).
final _now = DateTime(2026, 12, 4, 10);

/// Pauta em memória. Recorrência, fuso e permissões são do servidor.
class FakeAgendaRepository implements AgendaRepository {
  final Map<String, AgendaItem> store = {};
  final List<String> calls = [];
  final List<Map<String, dynamic>> bodies = [];
  final List<Object> failNext = [];

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  AgendaItem seed(
    String id,
    String title,
    DateTime localStart, {
    AgendaKind kind = AgendaKind.visit,
    AgendaStatus status = AgendaStatus.open,
    String ownerId = 'me',
    String? seriesId,
  }) => store[id] = AgendaItem(
    itemId: id,
    kind: kind,
    title: title,
    customerId: 'c1',
    customerName: 'Padaria São João',
    ownerId: ownerId,
    ownerName: ownerId == 'me' ? 'Eu' : 'Bruno',
    startsAt: localStart.toUtc(),
    durationMinutes: 30,
    remindMinutes: 30,
    status: status,
    seriesId: seriesId,
    version: 1,
  );

  List<AgendaItem> _sorted(Iterable<AgendaItem> items) =>
      items.toList()..sort((a, b) => a.startsAt.compareTo(b.startsAt));

  @override
  Future<List<AgendaItem>> range(DateTime from, DateTime to) async => _sorted(
    store.values.where(
      (i) =>
          i.status != AgendaStatus.canceled &&
          !i.startsAt.isBefore(from.toUtc()) &&
          i.startsAt.isBefore(to.toUtc()),
    ),
  );

  @override
  Future<List<AgendaItem>> overdue() async => _sorted(
    store.values.where(
      (i) => i.status == AgendaStatus.open && i.startsAt.isBefore(_now.toUtc()),
    ),
  );

  @override
  Future<AgendaItem> get(String id) async =>
      store[id] ??
      (throw const ApiProblem(
        status: 404,
        code: 'agenda-item-not-found',
        title: '',
      ));

  @override
  Future<(AgendaItem, int)> create(
    AgendaDraft draft, {
    required String idempotencyKey,
  }) async {
    _maybeFail();
    bodies.add(draft.toJson());
    calls.add('create');
    final count = draft.occurrences ?? 1;
    final item = store['n1'] = AgendaItem(
      itemId: 'n1',
      kind: draft.kind,
      title: draft.title,
      notes: draft.notes,
      customerId: draft.customerId,
      opportunityId: draft.opportunityId,
      ownerId: 'me',
      startsAt: draft.startsAt.toUtc(),
      durationMinutes: draft.durationMinutes,
      remindMinutes: draft.remindMinutes,
      status: AgendaStatus.open,
      seriesId: count > 1 ? 's1' : null,
      version: 1,
    );
    return (item, count);
  }

  @override
  Future<AgendaItem> update(
    String id,
    AgendaDraft draft,
    int version, {
    String? idempotencyKey,
  }) async {
    _maybeFail();
    bodies.add(draft.toJson(version: version));
    calls.add('update $id');
    return store[id] = store[id]!.copyWith(
      title: draft.title,
      startsAt: draft.startsAt.toUtc(),
      version: version + 1,
    );
  }

  @override
  Future<AgendaItem> done(
    String id,
    String? outcome, {
    String? idempotencyKey,
  }) async {
    _maybeFail();
    calls.add('done $id $outcome');
    return store[id] = store[id]!.copyWith(
      status: AgendaStatus.done,
      outcome: outcome,
    );
  }

  @override
  Future<AgendaItem> reopen(String id, {String? idempotencyKey}) async {
    _maybeFail();
    calls.add('reopen $id');
    return store[id] = store[id]!.copyWith(
      status: AgendaStatus.open,
      outcome: null,
    );
  }

  @override
  Future<int> cancel(
    String id, {
    bool following = false,
    String? idempotencyKey,
  }) async {
    _maybeFail();
    calls.add('cancel $id ${following ? 'FOLLOWING' : 'THIS'}');
    final item = store[id]!;
    final targets = following && item.seriesId != null
        ? store.values
              .where(
                (i) =>
                    i.seriesId == item.seriesId &&
                    !i.startsAt.isBefore(item.startsAt),
              )
              .toList()
        : [item];
    for (final t in targets) {
      store[t.itemId] = t.copyWith(status: AgendaStatus.canceled);
    }
    return targets.length;
  }

  @override
  Future<AgendaItem> checkin(String id, CheckinPosition p) async {
    _maybeFail();
    calls.add('checkin $id ${p.latitude} ${p.longitude} ${p.accuracy}');
    return store[id] = store[id]!.copyWith(
      checkin: AgendaCheckin(
        at: _now.toUtc(),
        latitude: p.latitude,
        longitude: p.longitude,
        accuracyMeters: p.accuracy,
      ),
    );
  }
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  group('pauta', () {
    late FakeAgendaRepository repo;
    late List<Object> locations;

    setUp(() {
      repo = FakeAgendaRepository();
      locations = [];
    });

    Future<GoRouter> pump(
      WidgetTester tester, {
      required String location,
    }) async {
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(
            path: '/pauta',
            builder: (_, _) => const AgendaPage(),
            routes: [
              GoRoute(
                path: 'nova',
                builder: (_, s) => switch (s.extra) {
                  final AgendaPrefill p => AgendaFormPage(prefill: p),
                  final DateTime d => AgendaFormPage(day: d),
                  _ => const AgendaFormPage(),
                },
              ),
              GoRoute(
                path: ':id',
                builder: (_, s) =>
                    AgendaDetailPage(itemId: s.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'editar',
                    builder: (_, s) =>
                        AgendaEditPage(itemId: s.pathParameters['id']!),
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
            agendaRepositoryProvider.overrideWithValue(repo),
            agendaNowProvider.overrideWithValue(() => _now),
            locationReaderProvider.overrideWithValue(() async {
              final next = locations.removeAt(0);
              if (next is CheckinPosition) return next;
              throw next;
            }),
            customerRepositoryProvider.overrideWithValue(
              FakeCustomerRepository([customer('c1', 'Padaria São João')]),
            ),
            sessionControllerProvider.overrideWith(() => SignedIn('me')),
            meProvider.overrideWith(
              (ref) async => fakeMe('me', MemberRole.seller),
            ),
            authControllerProvider.overrideWith(FakeAuthController.new),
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

    testWidgets('mostra o dia, os atrasados e navega entre dias', (
      tester,
    ) async {
      repo.seed('i1', 'Visita na padaria', DateTime(2026, 12, 4, 14));
      repo.seed(
        'i0',
        'Ligar para o mercado',
        DateTime(2026, 12, 2, 9),
        kind: AgendaKind.call,
      );
      repo.seed(
        'i2',
        'Reunião de amanhã',
        DateTime(2026, 12, 5, 9),
        kind: AgendaKind.meeting,
      );
      await pump(tester, location: '/pauta');

      expect(find.text('Hoje, 04/12'), findsOneWidget);
      expect(find.text('Atrasados'), findsOneWidget);
      expect(find.text('02/12 09:00'), findsOneWidget);
      expect(find.text('Visita na padaria'), findsOneWidget);
      expect(find.text('Reunião de amanhã'), findsNothing);
      expect(find.text('Hoje'), findsNothing);

      await tester.tap(find.byTooltip('Próximo dia'));
      await tester.pumpAndSettle();
      expect(find.text('Reunião de amanhã'), findsOneWidget);
      expect(find.text('Atrasados'), findsNothing);
      expect(find.text('Visita na padaria'), findsNothing);

      await tester.tap(find.byTooltip('Próximo dia'));
      await tester.pumpAndSettle();
      expect(find.text('Nada na pauta'), findsOneWidget);

      await tester.tap(find.text('Hoje'));
      await tester.pumpAndSettle();
      expect(find.text('Visita na padaria'), findsOneWidget);
    });

    testWidgets('novo compromisso exige título e manda a repetição', (
      tester,
    ) async {
      await pump(tester, location: '/pauta');
      await tester.tap(find.text('Novo compromisso'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(
        find.text('Informe o título (2 a 200 caracteres).'),
        findsOneWidget,
      );

      await tester.tap(find.text('Ligação'));
      await tester.enterText(
        find.widgetWithText(TextField, 'Título'),
        'Ligar para a padaria',
      );
      await tester.tap(find.text('Não repetir'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Toda semana').last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Quantas vezes (2 a 52)'),
        '60',
      );
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(find.text('Repetir de 2 a 52 vezes.'), findsOneWidget);
      expect(repo.calls, isEmpty);

      await tester.enterText(
        find.widgetWithText(TextField, 'Quantas vezes (2 a 52)'),
        '3',
      );
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.bodies.single, {
        'kind': 'CALL',
        'title': 'Ligar para a padaria',
        // Hoje: próxima hora cheia.
        'startsAt': DateTime(2026, 12, 4, 11).toUtc().toIso8601String(),
        'durationMinutes': 30,
        'remindMinutes': 30,
        'recurrence': {'frequency': 'WEEKLY', 'occurrences': 3},
      });
      expect(find.text('3 compromissos agendados.'), findsOneWidget);
      expect(find.text('Ligar para a padaria'), findsOneWidget);
    });

    testWidgets('agendar a partir da oportunidade liga e trava o cliente', (
      tester,
    ) async {
      final router = await pump(tester, location: '/pauta');
      unawaited(
        router.push(
          '/pauta/nova',
          extra: const AgendaPrefill(
            customerId: 'c1',
            customerName: 'Padaria São João',
            opportunityId: 'o1',
            title: 'Renovação',
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining('ao concluir, entra no histórico dela'),
        findsOneWidget,
      );
      expect(find.byTooltip('Tirar o cliente'), findsNothing);
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      final body = repo.bodies.single;
      expect(body['opportunityId'], 'o1');
      expect(body['title'], 'Renovação');
      expect(body.containsKey('customerId'), isFalse);
      expect(find.text('Compromisso agendado.'), findsOneWidget);
    });

    testWidgets('concluir pede o resultado; desfazer reabre', (tester) async {
      repo.seed('i1', 'Visita na padaria', DateTime(2026, 12, 4, 9));
      await pump(tester, location: '/pauta/i1');
      await tester.tap(find.text('Concluir'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Como foi? (opcional)'),
        'Pedido fechado',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Concluir').last);
      await tester.pumpAndSettle();
      expect(repo.calls, ['done i1 Pedido fechado']);
      expect(find.text('Resultado: Pedido fechado'), findsOneWidget);
      expect(find.text('Editar'), findsNothing);

      await tester.tap(find.text('Desfazer conclusão'));
      await tester.pumpAndSettle();
      expect(repo.calls.last, 'reopen i1');
      expect(find.text('Concluir'), findsOneWidget);
    });

    testWidgets('cancelar numa série oferece "este e os próximos"', (
      tester,
    ) async {
      for (var w = 0; w < 3; w++) {
        repo.seed(
          's$w',
          'Visita semanal',
          DateTime(2026, 12, 4 + 7 * w, 14),
          seriesId: 'serie',
        );
      }
      await pump(tester, location: '/pauta/s1');
      await tester.tap(find.text('Cancelar compromisso'));
      await tester.pumpAndSettle();
      expect(find.text('Só este'), findsOneWidget);
      await tester.tap(find.text('Este e os próximos'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['cancel s1 FOLLOWING']);
      expect(find.text('2 compromissos cancelados.'), findsOneWidget);
      expect(repo.store['s0']!.status, AgendaStatus.open);
      expect(find.text('Concluir'), findsNothing);
    });

    testWidgets('check-in: sem permissão avisa; depois registra uma vez', (
      tester,
    ) async {
      repo.seed('i1', 'Visita na padaria', DateTime(2026, 12, 4, 10));
      locations
        ..add(const LocationUnavailable('Sem permissão de localização.'))
        ..add((latitude: -23.5505, longitude: -46.6333, accuracy: 12));
      await pump(tester, location: '/pauta/i1');
      await tester.tap(find.text('Fazer check-in'));
      await tester.pumpAndSettle();
      expect(find.text('Sem permissão de localização.'), findsOneWidget);
      expect(repo.calls, isEmpty);

      await tester.tap(find.text('Fazer check-in'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['checkin i1 -23.5505 -46.6333 12']);
      expect(find.text('Fazer check-in'), findsNothing);
      expect(find.textContaining('precisão ~12 m'), findsOneWidget);
    });

    testWidgets('check-in só aparece para o responsável e em visitas', (
      tester,
    ) async {
      repo.seed(
        'i1',
        'Visita do Bruno',
        DateTime(2026, 12, 4, 10),
        ownerId: 'bruno',
      );
      repo.seed(
        'i2',
        'Ligação minha',
        DateTime(2026, 12, 4, 11),
        kind: AgendaKind.call,
      );
      await pump(tester, location: '/pauta/i1');
      expect(find.text('Visita do Bruno'), findsOneWidget);
      expect(find.text('Fazer check-in'), findsNothing);
      final router = GoRouter.of(tester.element(find.text('Visita do Bruno')));
      router.go('/pauta/i2');
      await tester.pumpAndSettle();
      expect(find.text('Ligação minha'), findsOneWidget);
      expect(find.text('Fazer check-in'), findsNothing);
    });
  });
}
