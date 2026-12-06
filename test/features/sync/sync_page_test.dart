import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/local/local_database.dart';
import 'package:tonis_crm/core/sync/sync_controller.dart';
import 'package:tonis_crm/features/sync/presentation/sync_page.dart';

class _FakeSync extends SyncController {
  _FakeSync(this.initial);

  final SyncStatus initial;
  List<SyncNotice> items = [
    SyncNotice(
      id: 1,
      message: 'Edição de Alfa: não foi aplicada. Alguém alterou antes.',
      createdAt: DateTime.utc(2026, 12, 6, 12),
    ),
  ];

  @override
  SyncStatus build() => initial;

  @override
  Future<List<SyncNotice>> notices() async => items;

  @override
  Future<void> clearNotices() async {
    items = [];
    state = state.copyWith(notices: 0);
  }

  @override
  Future<void> sync() async {}
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  testWidgets('faixa: offline com fila e aviso de conflito abre a tela', (
    tester,
  ) async {
    var opened = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          syncControllerProvider.overrideWith(
            () => _FakeSync(
              const SyncStatus(online: false, pending: 2, notices: 1),
            ),
          ),
        ],
        child: MaterialApp(
          home: SyncBanner(
            onOpen: () => opened++,
            child: const Scaffold(body: Text('conteúdo')),
          ),
        ),
      ),
    );
    expect(
      find.textContaining('2 alterações serão sincronizadas'),
      findsOneWidget,
    );
    expect(find.textContaining('1 alteração não foi aplicada'), findsOneWidget);
    await tester.tap(find.textContaining('1 alteração não foi aplicada'));
    expect(opened, 1);
  });

  testWidgets('online e sem avisos: sem faixa', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          syncControllerProvider.overrideWith(
            () => _FakeSync(const SyncStatus()),
          ),
        ],
        child: MaterialApp(
          home: SyncBanner(
            onOpen: () {},
            child: const Scaffold(body: Text('conteúdo')),
          ),
        ),
      ),
    );
    expect(find.textContaining('OFFLINE'), findsNothing);
    expect(find.textContaining('não foi aplicada'), findsNothing);
  });

  testWidgets('tela lista os avisos e limpa', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          syncControllerProvider.overrideWith(
            () => _FakeSync(const SyncStatus(notices: 1, pending: 1)),
          ),
        ],
        child: const MaterialApp(home: SyncPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('1 alteração aguardando envio.'), findsOneWidget);
    expect(find.textContaining('Edição de Alfa'), findsOneWidget);
    await tester.tap(find.text('Limpar avisos'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Edição de Alfa'), findsNothing);
    expect(find.textContaining('Nenhuma.'), findsOneWidget);
  });
}
