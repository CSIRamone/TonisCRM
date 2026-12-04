import 'package:flutter/material.dart';

import '../money/money.dart';
import '../theme/concrete_typography.dart';

/// Valor monetário com números tabulares (colunas alinhadas).
class MoneyText extends StatelessWidget {
  const MoneyText(this.value, {super.key, this.style});

  final Money value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final base =
        style ?? Theme.of(context).textTheme.bodyLarge ?? const TextStyle();
    return Text(value.format(), style: ConcreteTypography.numeric(base));
  }
}
