import 'package:json_annotation/json_annotation.dart';

import 'money.dart';

/// `Money` do contrato: `{ "amountCents": 24950, "currency": "BRL" }`.
///
/// Só leitura: o app nunca envia valores monetários ao servidor.
class MoneyJsonConverter implements JsonConverter<Money, Map<String, dynamic>> {
  const MoneyJsonConverter();

  @override
  Money fromJson(Map<String, dynamic> json) {
    final currency = json['currency'];
    final cents = json['amountCents'];
    if (currency != 'BRL' || cents is! int) {
      throw FormatException('Money fora do contrato: $currency');
    }
    return Money.cents(cents);
  }

  @override
  Map<String, dynamic> toJson(Money money) =>
      throw UnsupportedError('O app não envia valores monetários.');
}
