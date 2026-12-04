import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/money/money.dart';

void main() {
  test(
    'pro-rata do upgrade 3 -> 5 usuários bate com o backend (R\$ 39,92)',
    () {
      const diff = Money.cents(24950);
      expect(
        (diff - const Money.cents(14970)).prorate(12, 30),
        const Money.cents(3992),
      );
    },
  );

  test('arredonda HALF_UP, inclusive negativos', () {
    expect(const Money.cents(5).prorate(1, 2), const Money.cents(3));
    expect(const Money.cents(4).prorate(1, 3), const Money.cents(1));
    expect(const Money.cents(-5).prorate(1, 2), const Money.cents(-3));
  });

  test('recusa fração inválida', () {
    expect(() => const Money.cents(100).prorate(1, 0), throwsArgumentError);
  });

  test('formata em reais', () {
    expect(const Money.cents(123456).format(), 'R\$ 1.234,56');
    expect(const Money.cents(5).format(), 'R\$ 0,05');
  });
}
