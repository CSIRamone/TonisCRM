import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/agenda/application/agenda_providers.dart';
import 'package:tonis_crm/features/agenda/domain/agenda_models.dart';
import 'package:tonis_crm/features/app_update/application/url_opener.dart';
import 'package:tonis_crm/features/assistant/application/assistant_providers.dart';
import 'package:tonis_crm/features/assistant/application/assistant_runner.dart';
import 'package:tonis_crm/features/assistant/data/anthropic_direct_client.dart';
import 'package:tonis_crm/features/assistant/data/assistant_repository.dart';
import 'package:tonis_crm/features/assistant/data/byok_key_store.dart';
import 'package:tonis_crm/features/assistant/domain/assistant_models.dart';
import 'package:tonis_crm/features/assistant/domain/suggestion_parser.dart';
import 'package:tonis_crm/features/assistant/presentation/assistant_settings_page.dart';
import 'package:tonis_crm/features/assistant/presentation/assistant_sheet.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../customer/customer_fakes.dart';
import '../fakes.dart';

const _schema =
    '{"type":"object","additionalProperties":false,"required":["summary","nextActions"],'
    '"properties":{"summary":{"type":"string"},"nextActions":{"type":"array"}}}';

const _context = AssistantContext(
  system: 'Você é um assistente de vendas.',
  prompt: '<dados_do_crm>{"cliente":{"cidade":"Campinas"}}</dados_do_crm>',
  schema: _schema,
  termsVersion: 1,
);

AssistantSettings _settings({
  bool enabled = true,
  bool platform = true,
  bool byok = false,
  bool copy = true,
  List<String> consents = const [],
  int used = 3,
  bool canEdit = false,
  bool platformAvailable = true,
}) => AssistantSettings(
  policy: AssistantPolicy(
    enabled: enabled,
    allowPlatform: platform,
    allowByok: byok,
    allowCopy: copy,
    version: enabled ? 1 : 0,
  ),
  platformAvailable: platformAvailable,
  consents: consents,
  usage: AssistantUsage(month: '2026-12', used: used, limit: 100),
  termsVersion: 1,
  canEdit: canEdit,
);

class FakeAssistantRepository implements AssistantRepository {
  FakeAssistantRepository(this.current);

  AssistantSettings current;
  final List<String> calls = [];
  final List<Object> failNext = [];
  AssistantSuggestion suggestion = const AssistantSuggestion(
    summary: 'Cliente com proposta aberta há uma semana.',
    nextActions: [
      AssistantAction(
        kind: AssistantActionKind.call,
        title: 'Ligar sobre a proposta',
        inDays: 2,
        reason: 'Proposta parada',
      ),
      AssistantAction(
        kind: AssistantActionKind.whatsapp,
        title: 'Mandar novidades',
        inDays: 0,
        reason: '',
      ),
    ],
    usage: AssistantUsage(month: '2026-12', used: 4, limit: 100),
  );

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  @override
  Future<AssistantSettings> settings() async => current;

  @override
  Future<AssistantPolicy> updatePolicy(AssistantPolicy policy) async {
    _maybeFail();
    calls.add(
      'policy ${policy.enabled} ${policy.allowPlatform} ${policy.allowByok} '
      '${policy.allowCopy} v${policy.version}',
    );
    final saved = policy.copyWith(version: policy.version + 1);
    current = current.copyWith(policy: saved);
    return saved;
  }

  @override
  Future<void> setConsent(AssistantProvider provider, bool accepted) async {
    _maybeFail();
    calls.add('consent ${provider.wire} $accepted');
    current = current.copyWith(
      consents:
          accepted
                ? {...current.consents, provider.wire}.toList()
                : [...current.consents]
            ..remove(provider.wire),
    );
  }

  @override
  Future<AssistantContext> context(
    String customerId,
    AssistantProvider provider,
  ) async {
    _maybeFail();
    calls.add('context $customerId ${provider.wire}');
    return _context;
  }

  @override
  Future<AssistantSuggestion> summary(String customerId) async {
    _maybeFail();
    calls.add('summary $customerId');
    return suggestion;
  }
}

class FakeOpener implements UrlOpener {
  final List<Uri> opened = [];

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return true;
  }
}

http.Response _anthropic(Map<String, Object?> body, [int status = 200]) =>
    http.Response.bytes(
      utf8.encode(jsonEncode(body)),
      status,
      headers: {'content-type': 'application/json'},
    );

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  group('validação da resposta da IA', () {
    test('allowlist, prazo, limite de ações e mascaramento', () {
      final s = SuggestionParser.parse(
        jsonEncode({
          'summary':
              'Veja https://golpe.example e escreva para a@b.com ou 11 98765-4321.',
          'nextActions': [
            {'kind': 'DELETE_CUSTOMER', 'title': 'Apagar', 'inDays': 1},
            {'kind': 'CALL', 'title': 'Ligar', 'inDays': 99, 'reason': 'r'},
            {'kind': 'VISIT', 'title': 'Visitar', 'inDays': -4},
            {'kind': 'TASK', 'title': 'Tarefa', 'inDays': 3},
            {'kind': 'MEETING', 'title': 'Reunião', 'inDays': 5},
          ],
        }),
      );
      expect(s.summary, 'Veja [link] e escreva para [e-mail] ou [número]');
      expect(s.nextActions.map((a) => a.kind), [
        AssistantActionKind.call,
        AssistantActionKind.visit,
        AssistantActionKind.task,
      ]);
      expect(s.nextActions.map((a) => a.inDays), [30, 0, 3]);
    });

    test('não JSON, fora do esquema ou sem resumo é recusado', () {
      expect(
        () => SuggestionParser.parse('isto não é JSON'),
        throwsA(isA<InvalidSuggestion>()),
      );
      expect(
        () => SuggestionParser.parse('{"summary": 1, "nextActions": []}'),
        throwsA(isA<InvalidSuggestion>()),
      );
      expect(
        () => SuggestionParser.parse('{"summary": "  ", "nextActions": []}'),
        throwsA(isA<InvalidSuggestion>()),
      );
    });
  });

  group('chave própria (chamada direta)', () {
    test(
      'manda o pedido mascarado com esquema estrito e lê só o texto',
      () async {
        late http.Request sent;
        final client = AnthropicDirectClient(
          MockClient((request) async {
            sent = request;
            return _anthropic({
              'stop_reason': 'end_turn',
              'content': [
                {'type': 'thinking', 'thinking': 'pensando'},
                {
                  'type': 'text',
                  'text': jsonEncode({
                    'summary': 'Resumo curto.',
                    'nextActions': [
                      {'kind': 'CALL', 'title': 'Ligar', 'inDays': 1},
                    ],
                  }),
                },
              ],
            });
          }),
        );
        final s = await client.suggest('sk-ant-teste-123456789', _context);
        expect(s.summary, 'Resumo curto.');
        expect(s.nextActions.single.title, 'Ligar');
        expect(sent.url.toString(), 'https://api.anthropic.com/v1/messages');
        expect(sent.headers['x-api-key'], 'sk-ant-teste-123456789');
        expect(sent.headers['anthropic-version'], '2026-10-21');
        expect(
          sent.headers['anthropic-dangerous-direct-browser-access'],
          isNull,
        );
        final body = jsonDecode(sent.body) as Map<String, dynamic>;
        expect(body['model'], 'claude-opus-5-5');
        expect(body['system'], _context.system);
        expect(body['output_config'], {
          'effort': 'low',
          'format': {'type': 'json_schema', 'schema': jsonDecode(_schema)},
        });
        expect(sent.body, isNot(contains('sk-ant')));
      },
    );

    test('chave recusada, recusa da IA e saída inválida', () async {
      Future<ByokFailureKind> kindFor(http.Response r) async {
        try {
          await AnthropicDirectClient(
            MockClient((_) async => r),
          ).suggest('sk-ant-teste-123456789', _context);
        } on ByokFailure catch (e) {
          return e.kind;
        }
        fail('deveria falhar');
      }

      expect(
        await kindFor(_anthropic({'type': 'error'}, 401)),
        ByokFailureKind.invalidKey,
      );
      expect(
        await kindFor(_anthropic({'stop_reason': 'refusal', 'content': []})),
        ByokFailureKind.refused,
      );
      expect(
        await kindFor(
          _anthropic({
            'stop_reason': 'end_turn',
            'content': [
              {'type': 'text', 'text': 'sem JSON'},
            ],
          }),
        ),
        ByokFailureKind.invalidOutput,
      );
      expect(
        await kindFor(
          _anthropic({
            'error': {'message': 'Your credit balance is too low'},
          }, 400),
        ),
        ByokFailureKind.noCredits,
      );
    });

    test('texto para copiar leva instruções, dados e esquema', () {
      final text = AssistantRunner.copyText(_context);
      expect(text, contains(_context.system));
      expect(text, contains('<dados_do_crm>'));
      expect(text, contains(_schema));
    });
  });

  group('telas', () {
    late FakeAssistantRepository repo;
    late FakeOpener opener;
    late MemoryByokKeyStore keys;
    late List<Object?> agendaExtras;
    final c1 = customer('c1', 'Padaria São João');

    setUp(() {
      repo = FakeAssistantRepository(_settings());
      opener = FakeOpener();
      keys = MemoryByokKeyStore();
      agendaExtras = [];
    });

    Future<void> pump(
      WidgetTester tester, {
      String location = '/cliente',
      http.Client? anthropic,
    }) async {
      tester.view.physicalSize = const Size(1200, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(
            path: '/cliente',
            builder: (_, _) => Scaffold(
              body: Consumer(
                builder: (context, ref, _) => Center(
                  child: TextButton(
                    onPressed: () => showAssistant(context, ref, c1),
                    child: const Text('Abrir assistente'),
                  ),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/configuracoes/ia',
            builder: (_, _) => const AssistantSettingsPage(),
          ),
          GoRoute(
            path: '/pauta/nova',
            builder: (_, state) {
              agendaExtras.add(state.extra);
              return const Scaffold(body: Text('Formulário da pauta'));
            },
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            assistantRepositoryProvider.overrideWithValue(repo),
            byokKeyStoreProvider.overrideWithValue(keys),
            if (anthropic != null)
              anthropicDirectClientProvider.overrideWithValue(
                AnthropicDirectClient(anthropic),
              ),
            urlOpenerProvider.overrideWithValue(opener),
            agendaNowProvider.overrideWithValue(
              () => DateTime(2026, 12, 6, 10),
            ),
            sessionControllerProvider.overrideWith(() => SignedIn('bruno')),
            meProvider.overrideWith(
              (ref) async => fakeMe('bruno', MemberRole.seller),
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
    }

    Future<void> open(WidgetTester tester) async {
      await tester.tap(find.text('Abrir assistente'));
      await tester.pumpAndSettle();
    }

    testWidgets('desligado na empresa: só avisa', (tester) async {
      repo.current = _settings(enabled: false);
      await pump(tester);
      await open(tester);
      expect(
        find.textContaining('O assistente está desligado na empresa'),
        findsOneWidget,
      );
      expect(find.text('IA do Toni\'s'), findsNothing);
    });

    testWidgets(
      'IA do Toni\'s: consentimento, resumo e ações que só abrem o formulário',
      (tester) async {
        await pump(tester);
        await open(tester);
        expect(find.text('97 de 100 créditos neste mês'), findsOneWidget);
        expect(find.text('Minha chave (Anthropic)'), findsNothing);

        await tester.tap(find.text('IA do Toni\'s'));
        await tester.pumpAndSettle();
        expect(find.text('Usar "IA do Toni\'s"?'), findsOneWidget);
        await tester.tap(find.text('Concordo'));
        await tester.pumpAndSettle();

        expect(repo.calls, ['consent PLATFORM true', 'summary c1']);
        expect(
          find.text('Cliente com proposta aberta há uma semana.'),
          findsOneWidget,
        );
        expect(find.text('Ligação · em 2 dias'), findsOneWidget);
        expect(find.text('WhatsApp · hoje'), findsOneWidget);
        expect(find.text('Abrir WhatsApp'), findsOneWidget);

        await tester.tap(find.text('Agendar'));
        await tester.pumpAndSettle();
        expect(find.text('Formulário da pauta'), findsOneWidget);
        final prefill = agendaExtras.single! as AgendaPrefill;
        expect(prefill.customerId, 'c1');
        expect(prefill.title, 'Ligar sobre a proposta');
        expect(prefill.kind, AgendaKind.call);
        expect(prefill.day, DateTime(2026, 12, 8));
        // Nada foi gravado na pauta pelo assistente.
        expect(repo.calls, ['consent PLATFORM true', 'summary c1']);
      },
    );

    testWidgets('créditos acabaram: avisa sem travar e sobra copiar', (
      tester,
    ) async {
      repo.current = _settings(consents: ['PLATFORM', 'COPY']);
      repo.failNext.add(
        const ApiProblem(
          status: 429,
          code: 'ai-credits-exhausted',
          title: 'acabou',
        ),
      );
      await pump(tester);
      await open(tester);
      await tester.tap(find.text('IA do Toni\'s'));
      await tester.pumpAndSettle();
      expect(find.text(creditsExhaustedMessage), findsOneWidget);

      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.tap(find.text('Copiar e abrir outro app'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['context c1 COPY']);
      expect(copied.single, contains('<dados_do_crm>'));
      expect(find.text('Pedido copiado'), findsOneWidget);
      await tester.tap(find.text('Abrir Claude'));
      expect(opener.opened.single.toString(), 'https://claude.ai/new');
    });

    testWidgets('créditos zerados desabilitam a IA do Toni\'s', (tester) async {
      repo.current = _settings(used: 100);
      await pump(tester);
      await open(tester);
      expect(
        find.text('Os créditos de IA acabaram neste mês.'),
        findsOneWidget,
      );
      await tester.tap(find.text('IA do Toni\'s'));
      await tester.pumpAndSettle();
      expect(repo.calls, isEmpty);
    });

    testWidgets('chave própria: chama a Anthropic do aparelho', (tester) async {
      repo.current = _settings(platform: false, byok: true, consents: ['BYOK']);
      await keys.write('bruno', 'sk-ant-teste-123456789');
      var anthropicCalls = 0;
      await pump(
        tester,
        anthropic: MockClient((_) async {
          anthropicCalls++;
          return _anthropic({
            'stop_reason': 'end_turn',
            'content': [
              {
                'type': 'text',
                'text': jsonEncode({
                  'summary': 'Resumo pela chave própria.',
                  'nextActions': <Object>[],
                }),
              },
            ],
          });
        }),
      );
      await open(tester);
      await tester.tap(find.text('Minha chave (Anthropic)'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['context c1 BYOK']);
      expect(anthropicCalls, 1);
      expect(find.text('Resumo pela chave própria.'), findsOneWidget);
    });

    testWidgets('configurações: admin liga com opções; vendedor só lê', (
      tester,
    ) async {
      repo.current = _settings(enabled: false, canEdit: true);
      await pump(tester, location: '/configuracoes/ia');
      await tester.tap(find.text('Assistente ligado'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Minha chave (Anthropic)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['policy true true true true v0']);
      expect(find.text('Seus consentimentos'), findsOneWidget);

      // Chave própria: valida o formato, guarda só no aparelho e remove.
      await tester.enterText(
        find.widgetWithText(TextField, 'Chave (sk-ant-…)'),
        'abc',
      );
      await tester.tap(find.text('Salvar chave'));
      await tester.pumpAndSettle();
      expect(
        find.text('A chave da Anthropic começa com "sk-ant-".'),
        findsOneWidget,
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Chave (sk-ant-…)'),
        'sk-ant-teste-123456789',
      );
      await tester.tap(find.text('Salvar chave'));
      await tester.pumpAndSettle();
      expect(await keys.read('bruno'), 'sk-ant-teste-123456789');
      expect(find.text('Chave salva (termina em 6789).'), findsOneWidget);
      await tester.tap(find.text('Remover chave'));
      await tester.pumpAndSettle();
      expect(await keys.read('bruno'), isNull);
    });

    testWidgets('configurações: vendedor não altera a política', (
      tester,
    ) async {
      await pump(tester, location: '/configuracoes/ia');
      expect(
        find.text('Só administradores alteram estas opções.'),
        findsOneWidget,
      );
      expect(find.text('Salvar'), findsNothing);
      final toggle = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Assistente ligado'),
      );
      expect(toggle.onChanged, isNull);
    });
  });
}
