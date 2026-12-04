import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';

part 'plan_offer.freezed.dart';
part 'plan_offer.g.dart';

enum BillingCycle {
  @JsonValue('MONTHLY')
  monthly,
  @JsonValue('ANNUAL')
  annual,
}

/// Espelho de `PlanPrice` no contrato.
@freezed
abstract class PlanPrice with _$PlanPrice {
  const factory PlanPrice({
    required String priceId,
    required BillingCycle cycle,
    @MoneyJsonConverter() required Money amount,
  }) = _PlanPrice;

  factory PlanPrice.fromJson(Map<String, dynamic> json) =>
      _$PlanPriceFromJson(json);
}

/// Espelho de `PlanOffer` no contrato. Preços vêm sempre do servidor.
@freezed
abstract class PlanOffer with _$PlanOffer {
  const PlanOffer._();

  const factory PlanOffer({
    required String code,
    required int seatLimit,
    required List<PlanPrice> prices,
  }) = _PlanOffer;

  factory PlanOffer.fromJson(Map<String, dynamic> json) =>
      _$PlanOfferFromJson(json);

  Money? priceFor(BillingCycle cycle) {
    for (final p in prices) {
      if (p.cycle == cycle) return p.amount;
    }
    return null;
  }

  /// Quanto o anual economiza em relação a 12 mensalidades (só exibição).
  Money? get annualSavings {
    final monthly = priceFor(BillingCycle.monthly);
    final annual = priceFor(BillingCycle.annual);
    if (monthly == null || annual == null) return null;
    final savings = Money.cents(monthly.cents * 12) - annual;
    return savings.cents > 0 ? savings : null;
  }
}

/// Nome do plano para exibição.
String planLabel(String code, {int? seatLimit}) {
  if (code == 'TRIAL') return 'Teste grátis';
  final seats = seatLimit ?? int.tryParse(code.replaceFirst('USERS_', ''));
  return seats == null ? code : '$seats usuários';
}
