import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/meta/application/client_config_providers.dart';
import 'package:tonis_crm/core/meta/domain/client_config.dart';
import 'package:tonis_crm/core/meta/domain/client_platform.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/app_update/application/update_gate.dart';
import 'package:tonis_crm/features/app_update/application/url_opener.dart';
import 'package:tonis_crm/features/app_update/presentation/update_required_page.dart';

ClientConfig _config({required bool updateRequired, String? updateUrl}) =>
    ClientConfig(
      platform: 'android',
      minSupportedVersion: '0.2.0',
      updateRequired: updateRequired,
      updateUrl: updateUrl,
      billingSurface: BillingSurface.infoOnly,
      serverTime: DateTime.utc(2026, 12, 4),
    );

class _FakeOpener implements UrlOpener {
  final opened = <Uri>[];

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return true;
  }
}

Future<UpdateGate> _gate(
  ClientPlatform platform,
  Future<ClientConfig> Function() config,
) async {
  final container = ProviderContainer(
    retry: (_, __) => null,
    overrides: [
      clientPlatformProvider.overrideWithValue(platform),
      clientConfigProvider.overrideWith((ref) => config()),
    ],
  );
  addTearDown(container.dispose);
  final sub = container.listen(updateGateProvider, (_, __) {});
  addTearDown(sub.close);
  try {
    await container.read(clientConfigProvider.future);
  } on Object {
    // erro esperado em alguns casos
  }
  return container.read(updateGateProvider);
}

void main() {
  group('decisão', () {
    test('versão suportada segue', () async {
      expect(
        await _gate(
          ClientPlatform.android,
          () async => _config(updateRequired: false),
        ),
        isA<UpdateAllowed>(),
      );
    });

    test('Android antigo bloqueia e oferece download HTTPS', () async {
      final gate = await _gate(
        ClientPlatform.android,
        () async => _config(
          updateRequired: true,
          updateUrl: 'https://download.tonis.test/app.apk',
        ),
      );
      expect(gate, isA<UpdateRequired>());
      expect(
        (gate as UpdateRequired).downloadUrl,
        Uri.parse('https://download.tonis.test/app.apk'),
      );
      expect(gate.minSupportedVersion, '0.2.0');
    });

    test('link sem HTTPS é descartado', () async {
      final gate = await _gate(
        ClientPlatform.android,
        () async => _config(
          updateRequired: true,
          updateUrl: 'http://download.tonis.test/app.apk',
        ),
      );
      expect((gate as UpdateRequired).downloadUrl, isNull);
    });

    test('iOS e web bloqueiam sem link de download', () async {
      for (final p in [ClientPlatform.ios, ClientPlatform.web]) {
        final gate = await _gate(
          p,
          () async => _config(
            updateRequired: true,
            updateUrl: 'https://download.tonis.test/app.apk',
          ),
        );
        expect((gate as UpdateRequired).downloadUrl, isNull, reason: p.name);
      }
    });

    test('sem conexão o app segue (uso offline)', () async {
      expect(
        await _gate(
          ClientPlatform.android,
          () async => throw const NetworkFailure('connection'),
        ),
        isA<UpdateAllowed>(),
      );
    });
  });

  group('URL de download', () {
    test('aceita só HTTPS absoluta sem credenciais', () {
      expect(safeDownloadUrl('https://d.tonis.test/a.apk'), isNotNull);
      expect(safeDownloadUrl('http://d.tonis.test/a.apk'), isNull);
      expect(safeDownloadUrl('javascript:alert(1)'), isNull);
      expect(safeDownloadUrl('https://user:pass@d.tonis.test/a.apk'), isNull);
      expect(safeDownloadUrl('/relativo.apk'), isNull);
      expect(safeDownloadUrl(null), isNull);
    });
  });

  group('tela', () {
    Future<_FakeOpener> pump(WidgetTester tester, UpdateRequired gate) async {
      final opener = _FakeOpener();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [urlOpenerProvider.overrideWithValue(opener)],
          child: MaterialApp(
            theme: ConcreteTheme.light(),
            home: UpdateRequiredPage(gate: gate),
          ),
        ),
      );
      return opener;
    }

    testWidgets('Android com link abre o download', (tester) async {
      final url = Uri.parse('https://download.tonis.test/app.apk');
      final opener = await pump(
        tester,
        UpdateRequired(
          platform: ClientPlatform.android,
          minSupportedVersion: '0.2.0',
          downloadUrl: url,
        ),
      );
      expect(find.text('Versão mínima: 0.2.0'), findsOneWidget);
      await tester.tap(find.text('Baixar atualização'));
      expect(opener.opened, [url]);
    });

    testWidgets('iOS orienta a App Store e não mostra botão', (tester) async {
      await pump(
        tester,
        const UpdateRequired(
          platform: ClientPlatform.ios,
          minSupportedVersion: '0.2.0',
        ),
      );
      expect(find.text('Atualize o app pela App Store.'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
    });

    testWidgets('o app inteiro fica atrás do bloqueio', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            updateGateProvider.overrideWithValue(
              const UpdateRequired(
                platform: ClientPlatform.web,
                minSupportedVersion: '0.2.0',
              ),
            ),
          ],
          child: MaterialApp(
            theme: ConcreteTheme.light(),
            home: const UpdateGateScope(child: Text('conteúdo do app')),
          ),
        ),
      );
      expect(find.text('conteúdo do app'), findsNothing);
      expect(find.text('ATUALIZAÇÃO OBRIGATÓRIA'), findsOneWidget);
    });
  });
}
