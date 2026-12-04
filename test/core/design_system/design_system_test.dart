import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/design_system/design_system.dart';
import 'package:tonis_crm/core/money/money.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: ConcreteTheme.light(),
  home: Scaffold(body: child),
);

void main() {
  testWidgets('cada estado tem forma e texto, não só cor', (tester) async {
    for (final status in SubscriptionStatus.values) {
      await tester.pumpWidget(_wrap(StatusBadge(status: status)));
      final glyph = tester.widget<StatusGlyph>(find.byType(StatusGlyph));
      expect(glyph.shape, status.shape);
      expect(find.text(status.label), findsOneWidget);
      expect(find.bySemanticsLabel(status.semanticLabel), findsOneWidget);
    }
  });

  testWidgets('formas dos estados são todas diferentes', (tester) async {
    final shapes = SubscriptionStatus.values.map((s) => s.shape).toSet();
    expect(shapes, hasLength(SubscriptionStatus.values.length));
  });

  testWidgets('dinheiro usa números tabulares', (tester) async {
    await tester.pumpWidget(_wrap(const MoneyText(Money.cents(123456))));
    final text = tester.widget<Text>(find.text('R\$ 1.234,56'));
    expect(
      text.style?.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });

  testWidgets('faixa offline é anunciada e mostra pendências', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_wrap(const OfflineBanner(pendingChanges: 2)));
    expect(find.textContaining('OFFLINE'), findsOneWidget);
    expect(find.textContaining('2 alterações'), findsOneWidget);
    final semantics = tester.getSemantics(find.byType(OfflineBanner));
    expect(semantics.flagsCollection.isLiveRegion, isTrue);
    handle.dispose();
  });

  testWidgets('métrica é lida como uma frase só', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const MetricTile(label: 'Meta', value: '72%', note: 'Faltam 8 dias'),
      ),
    );
    expect(find.bySemanticsLabel('Meta: 72%. Faltam 8 dias'), findsOneWidget);
  });

  testWidgets('botões respeitam alvo de toque de 48 dp', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Center(
          child: FilledButton(onPressed: () {}, child: const Text('Ok')),
        ),
      ),
    );
    final size = tester.getSize(find.byType(FilledButton));
    expect(size.height, greaterThanOrEqualTo(ConcreteSpacing.minTouchTarget));
    expect(size.width, greaterThanOrEqualTo(ConcreteSpacing.minTouchTarget));
  });
}
