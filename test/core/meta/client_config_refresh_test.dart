import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/meta/application/client_config_providers.dart';
import 'package:tonis_crm/core/meta/application/client_config_refresh.dart';
import 'package:tonis_crm/core/meta/domain/client_config.dart';
import 'package:tonis_crm/core/meta/presentation/client_config_lifecycle.dart';
import 'package:tonis_crm/core/network/api_exception.dart';

ClientConfig _config({bool updateRequired = false}) => ClientConfig(
  platform: 'android',
  minSupportedVersion: '0.2.0',
  updateRequired: updateRequired,
  billingSurface: BillingSurface.infoOnly,
  serverTime: DateTime.utc(2026, 12, 4),
);

/// Servidor falso: conta chamadas e responde conforme [respond].
class _FakeServer {
  int calls = 0;
  Future<ClientConfig> Function() respond = () async => _config();

  Future<ClientConfig> call() {
    calls++;
    return respond();
  }
}

void main() {
  group('regra', () {
    final t0 = DateTime(2026, 12, 4, 10);

    test('sem resultado válido, consulta', () {
      expect(shouldRefreshOnResume(lastSuccess: null, now: t0), isTrue);
    });

    test('antes de 5 minutos, não consulta', () {
      expect(
        shouldRefreshOnResume(
          lastSuccess: t0,
          now: t0.add(const Duration(minutes: 4, seconds: 59)),
        ),
        isFalse,
      );
    });

    test('a partir de 5 minutos, consulta', () {
      expect(
        shouldRefreshOnResume(
          lastSuccess: t0,
          now: t0.add(const Duration(minutes: 5)),
        ),
        isTrue,
      );
    });
  });

  group('refresher', () {
    late DateTime clock;
    late _FakeServer server;
    late ProviderContainer container;

    setUp(() {
      clock = DateTime(2026, 12, 4, 10);
      server = _FakeServer();
      container = ProviderContainer(
        retry: (_, __) => null,
        overrides: [
          nowProvider.overrideWithValue(() => clock),
          clientConfigProvider.overrideWith((ref) => server()),
        ],
      );
      addTearDown(container.dispose);
    });

    Future<void> settle() async {
      try {
        await container.read(clientConfigProvider.future);
      } on Object {
        // erro esperado em alguns casos
      }
    }

    test('volta rápida não reconsulta; depois de 5 minutos, sim', () async {
      container.read(clientConfigRefresherProvider);
      await settle();
      expect(server.calls, 1);
      expect(container.read(clientConfigRefresherProvider), clock);

      clock = clock.add(const Duration(minutes: 2));
      expect(
        container.read(clientConfigRefresherProvider.notifier).onResumed(),
        isFalse,
      );
      await settle();
      expect(server.calls, 1);

      clock = clock.add(const Duration(minutes: 4));
      expect(
        container.read(clientConfigRefresherProvider.notifier).onResumed(),
        isTrue,
      );
      await settle();
      expect(server.calls, 2);
      expect(
        container.read(clientConfigRefresherProvider),
        clock,
        reason: 'registra o novo sucesso',
      );
    });

    test(
      'se a última consulta falhou (offline), reconsulta na volta',
      () async {
        server.respond = () async => throw const NetworkFailure('connection');
        container.read(clientConfigRefresherProvider);
        await settle();
        expect(container.read(clientConfigRefresherProvider), isNull);

        server.respond = () async => _config(updateRequired: true);
        clock = clock.add(const Duration(seconds: 10));
        expect(
          container.read(clientConfigRefresherProvider.notifier).onResumed(),
          isTrue,
        );
        await settle();
        expect(server.calls, 2);
        expect(
          container.read(clientConfigProvider).value?.updateRequired,
          isTrue,
        );
      },
    );

    test(
      'valor anterior continua disponível durante a nova consulta',
      () async {
        final sub = container.listen(clientConfigProvider, (_, __) {});
        addTearDown(sub.close);
        container.read(clientConfigRefresherProvider);
        await settle();

        clock = clock.add(const Duration(minutes: 10));
        container.read(clientConfigRefresherProvider.notifier).onResumed();
        final during = container.read(clientConfigProvider);
        expect(during.isLoading, isTrue);
        expect(during.value, isNotNull);
      },
    );
  });

  testWidgets('voltar do segundo plano depois de 5 minutos reconsulta', (
    tester,
  ) async {
    var clock = DateTime(2026, 12, 4, 10);
    final server = _FakeServer();

    await tester.pumpWidget(
      ProviderScope(
        retry: (_, __) => null,
        overrides: [
          nowProvider.overrideWithValue(() => clock),
          clientConfigProvider.overrideWith((ref) => server()),
        ],
        child: const MaterialApp(
          home: ClientConfigLifecycle(child: Text('app')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(server.calls, 1);

    Future<void> backgroundAndReturn() async {
      for (final s in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
      await tester.pumpAndSettle();
    }

    clock = clock.add(const Duration(minutes: 1));
    await backgroundAndReturn();
    expect(server.calls, 1, reason: 'volta rápida não reconsulta');

    clock = clock.add(const Duration(minutes: 5));
    await backgroundAndReturn();
    expect(server.calls, 2);
  });
}
