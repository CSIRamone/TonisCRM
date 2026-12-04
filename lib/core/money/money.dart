import 'package:intl/intl.dart';

/// Valor monetário em centavos de real. Nunca `double` para dinheiro.
///
/// O cliente só formata e exibe: valores cobrados vêm sempre do servidor (cotação).
/// `int` é seguro no web até 2^53 centavos (muito acima de qualquer valor do produto).
final class Money implements Comparable<Money> {
  const Money.cents(this.cents);

  static const zero = Money.cents(0);

  final int cents;

  static final NumberFormat _brl = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: r'R$',
    decimalDigits: 2,
  );

  Money operator +(Money other) => Money.cents(cents + other.cents);

  Money operator -(Money other) => Money.cents(cents - other.cents);

  /// Fração `numerator/denominator` do valor, arredondada HALF_UP (igual ao backend).
  Money prorate(int numerator, int denominator) {
    if (denominator <= 0 || numerator < 0) {
      throw ArgumentError('Fração inválida: $numerator/$denominator');
    }
    final product = cents * numerator;
    final quotient = product ~/ denominator;
    final remainder = (product % denominator).abs();
    final roundsAway = remainder * 2 >= denominator;
    if (!roundsAway) return Money.cents(quotient);
    return Money.cents(product >= 0 ? quotient + 1 : quotient - 1);
  }

  /// Formato brasileiro, ex. `R$ 1.234,56` (com espaço inseparável).
  String format() => _brl.format(cents / 100);

  bool get isNegative => cents < 0;

  @override
  int compareTo(Money other) => cents.compareTo(other.cents);

  @override
  bool operator ==(Object other) => other is Money && other.cents == cents;

  @override
  int get hashCode => cents.hashCode;

  @override
  String toString() => 'Money($cents)';
}
