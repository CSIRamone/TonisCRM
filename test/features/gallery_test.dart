import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/app.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/design_system/design_system.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/features/app_update/application/update_gate.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import 'fakes.dart';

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
          authControllerProvider.overrideWith(FakeAuthController.new),
          sessionControllerProvider.overrideWith(() => SignedIn('dona')),
          meProvider.overrideWith(
            (ref) async => fakeMe('dona', MemberRole.owner),
          ),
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

  testWidgets('sem sessão, o início leva ao login', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          updateGateProvider.overrideWithValue(const UpdateAllowed()),
          authControllerProvider.overrideWith(_SignedOut.new),
        ],
        child: const TonisCrmApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Entrar'), findsWidgets);
    expect(find.widgetWithText(TextField, 'Senha'), findsOneWidget);
  });
}

class _SignedOut extends FakeAuthController {
  @override
  AuthStatus build() => AuthStatus.signedOut;
}
