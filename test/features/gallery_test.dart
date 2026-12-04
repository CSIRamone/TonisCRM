import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/app.dart';
import 'package:tonis_crm/core/design_system/design_system.dart';
import 'package:tonis_crm/features/app_update/application/update_gate.dart';

void main() {
  testWidgets('app abre a galeria pelo início e alterna o modo offline', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          updateGateProvider.overrideWithValue(const UpdateAllowed()),
        ],
        child: const TonisCrmApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Design system'));
    await tester.pumpAndSettle();

    expect(find.text('Painel do mês'), findsOneWidget);
    expect(find.byType(OfflineBanner), findsNothing);

    await tester.tap(find.text('Simular offline'));
    await tester.pumpAndSettle();
    expect(find.byType(OfflineBanner), findsOneWidget);
  });
}
