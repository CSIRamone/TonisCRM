import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';

part 'sales_models.freezed.dart';
part 'sales_models.g.dart';

/// Produto do catálogo. Preço e imposto são do servidor; o app só exibe.
@freezed
abstract class Product with _$Product {
  const factory Product({
    required String productId,
    String? sku,
    required String name,
    required String unit,
    @MoneyJsonConverter() required Money price,
    required int taxBps,
    required int version,
    required bool archived,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

final class ProductPage {
  const ProductPage({required this.items, required this.hasMore});

  factory ProductPage.fromJson(Map<String, dynamic> json) => ProductPage(
    items: [
      for (final p in json['items'] as List<dynamic>)
        Product.fromJson(p as Map<String, dynamic>),
    ],
    hasMore: json['hasMore'] as bool,
  );

  final List<Product> items;
  final bool hasMore;
}

/// Cadastro de produto (só admin). Preço digitado pelo admin é dado de catálogo, não cobrança.
final class ProductDraft {
  const ProductDraft({
    this.sku,
    required this.name,
    required this.unit,
    required this.priceCents,
    required this.taxBps,
  });

  final String? sku;
  final String name;
  final String unit;
  final int priceCents;
  final int taxBps;

  Map<String, dynamic> toJson({int? version}) => {
    'sku': ?sku,
    'name': name,
    'unit': unit,
    'priceCents': priceCents,
    'taxBps': taxBps,
    'version': ?version,
  };
}

enum SaleStatus {
  @JsonValue('DRAFT')
  draft('RASCUNHO', 'Rascunhos'),
  @JsonValue('CLOSED')
  closed('FECHADA', 'Fechadas'),
  @JsonValue('CANCELED')
  canceled('CANCELADA', 'Canceladas');

  const SaleStatus(this.label, this.filterLabel);

  final String label;
  final String filterLabel;

  String get wire => switch (this) {
    draft => 'DRAFT',
    closed => 'CLOSED',
    canceled => 'CANCELED',
  };
}

/// Item com a cópia do produto feita quando o rascunho foi salvo.
@freezed
abstract class SaleItem with _$SaleItem {
  const factory SaleItem({
    required String productId,
    required String productName,
    required String unit,
    required num quantity,
    @MoneyJsonConverter() required Money unitPrice,
    required int taxBps,
    @MoneyJsonConverter() required Money gross,
  }) = _SaleItem;

  factory SaleItem.fromJson(Map<String, dynamic> json) =>
      _$SaleItemFromJson(json);
}

/// Venda completa. Todos os valores são calculados pelo servidor.
@freezed
abstract class Sale with _$Sale {
  const factory Sale({
    required String saleId,
    required int number,
    required String customerId,
    required String customerName,
    required String sellerId,
    @JsonKey(unknownEnumValue: SaleStatus.draft) required SaleStatus status,
    @Default(<SaleItem>[]) List<SaleItem> items,
    required int discountBps,
    @MoneyJsonConverter() required Money itemsGross,
    @MoneyJsonConverter() required Money discount,
    @MoneyJsonConverter() required Money freight,
    @MoneyJsonConverter() required Money taxes,
    @MoneyJsonConverter() required Money total,
    String? notes,
    required int version,
    required bool closeRequiresStepUp,
    required DateTime createdAt,
    DateTime? closedAt,
    String? commissionId,
    DateTime? canceledAt,
    String? cancelReason,
  }) = _Sale;

  factory Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);
}

@freezed
abstract class SaleSummary with _$SaleSummary {
  const factory SaleSummary({
    required String saleId,
    required int number,
    required String customerId,
    required String customerName,
    required String sellerId,
    @JsonKey(unknownEnumValue: SaleStatus.draft) required SaleStatus status,
    @MoneyJsonConverter() required Money total,
    required DateTime createdAt,
    DateTime? closedAt,
  }) = _SaleSummary;

  factory SaleSummary.fromJson(Map<String, dynamic> json) =>
      _$SaleSummaryFromJson(json);
}

final class SalePage {
  const SalePage({required this.items, required this.hasMore});

  factory SalePage.fromJson(Map<String, dynamic> json) => SalePage(
    items: [
      for (final s in json['items'] as List<dynamic>)
        SaleSummary.fromJson(s as Map<String, dynamic>),
    ],
    hasMore: json['hasMore'] as bool,
  );

  final List<SaleSummary> items;
  final bool hasMore;
}

/// Linha do rascunho: só o produto e a quantidade (texto como digitado, ex. "1,5").
final class SaleLineDraft {
  const SaleLineDraft({required this.product, required this.quantity});

  final Product product;
  final String quantity;
}

/// O que o app manda: ids, quantidade, desconto em bps e frete negociado. Preço e totais, nunca.
final class SaleDraft {
  const SaleDraft({
    required this.customerId,
    required this.lines,
    this.discountBps = 0,
    this.freightCents = 0,
    this.notes,
  });

  final String customerId;
  final List<SaleLineDraft> lines;
  final int discountBps;
  final int freightCents;
  final String? notes;

  /// Quantidades inválidas devem ser barradas antes com [SalesInput.quantity].
  Map<String, dynamic> toJson({int? version}) => {
    'customerId': customerId,
    'items': [
      for (final l in lines)
        {
          'productId': l.product.productId,
          'quantity': SalesInput.quantity(l.quantity),
        },
    ],
    'discountBps': discountBps,
    'freightCents': freightCents,
    'notes': ?notes,
    'version': ?version,
  };
}

/// Leitura e escrita dos números no formato brasileiro.
abstract final class SalesInput {
  static final _quantity = NumberFormat('#,##0.###', 'pt_BR');
  static final _percent = NumberFormat('#,##0.##', 'pt_BR');
  static final _amount = RegExp(
    r'^\d{1,3}(\.\d{3})*(,\d{1,2})?$|^\d+(,\d{1,2})?$',
  );
  static final _decimal = RegExp(r'^\d+(,\d{1,3})?$');
  static final _pct = RegExp(r'^\d{1,3}(,\d{1,2})?$');

  /// "1,5" → 1.5 (até 3 casas, maior que zero, até 1 milhão). `null` se inválido.
  static num? quantity(String text) {
    final t = text.trim();
    if (!_decimal.hasMatch(t)) return null;
    final parts = t.split(',');
    final milli =
        int.parse(parts[0]) * 1000 +
        (parts.length == 2 ? int.parse(parts[1].padRight(3, '0')) : 0);
    if (milli <= 0 || milli > 1000000000) return null;
    return milli % 1000 == 0 ? milli ~/ 1000 : milli / 1000;
  }

  static String formatQuantity(num q) => _quantity.format(q);

  /// "1.234,56" ou "1234,5" → centavos. Vazio vale zero. `null` se inválido.
  static int? cents(String text) {
    final t = text.trim().replaceFirst(RegExp(r'^R\$\s*'), '');
    if (t.isEmpty) return 0;
    if (!_amount.hasMatch(t)) return null;
    final parts = t.replaceAll('.', '').split(',');
    final reais = int.tryParse(parts[0]);
    if (reais == null || reais > 100000000) return null;
    final centavos = parts.length == 2
        ? int.parse(parts[1].padRight(2, '0'))
        : 0;
    return reais * 100 + centavos;
  }

  static String formatCents(int cents) {
    final reais = cents ~/ 100;
    final c = (cents % 100).toString().padLeft(2, '0');
    return '${NumberFormat('#,##0', 'pt_BR').format(reais)},$c';
  }

  /// "5,5" (%) → 550 bps. Vazio vale zero. `null` se inválido ou acima de 100%.
  static int? bps(String text) {
    final t = text.trim().replaceAll('%', '').trim();
    if (t.isEmpty) return 0;
    if (!_pct.hasMatch(t)) return null;
    final parts = t.split(',');
    final value =
        int.parse(parts[0]) * 100 +
        (parts.length == 2 ? int.parse(parts[1].padRight(2, '0')) : 0);
    return value > 10000 ? null : value;
  }

  static String formatBps(int bps) => '${_percent.format(bps / 100)}%';
}
