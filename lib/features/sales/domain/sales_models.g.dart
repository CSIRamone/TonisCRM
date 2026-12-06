// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  productId: json['productId'] as String,
  sku: json['sku'] as String?,
  name: json['name'] as String,
  unit: json['unit'] as String,
  price: const MoneyJsonConverter().fromJson(
    json['price'] as Map<String, dynamic>,
  ),
  taxBps: (json['taxBps'] as num).toInt(),
  version: (json['version'] as num).toInt(),
  archived: json['archived'] as bool,
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'productId': instance.productId,
  'sku': instance.sku,
  'name': instance.name,
  'unit': instance.unit,
  'price': const MoneyJsonConverter().toJson(instance.price),
  'taxBps': instance.taxBps,
  'version': instance.version,
  'archived': instance.archived,
};

_SaleItem _$SaleItemFromJson(Map<String, dynamic> json) => _SaleItem(
  productId: json['productId'] as String,
  productName: json['productName'] as String,
  unit: json['unit'] as String,
  quantity: json['quantity'] as num,
  unitPrice: const MoneyJsonConverter().fromJson(
    json['unitPrice'] as Map<String, dynamic>,
  ),
  taxBps: (json['taxBps'] as num).toInt(),
  gross: const MoneyJsonConverter().fromJson(
    json['gross'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SaleItemToJson(_SaleItem instance) => <String, dynamic>{
  'productId': instance.productId,
  'productName': instance.productName,
  'unit': instance.unit,
  'quantity': instance.quantity,
  'unitPrice': const MoneyJsonConverter().toJson(instance.unitPrice),
  'taxBps': instance.taxBps,
  'gross': const MoneyJsonConverter().toJson(instance.gross),
};

_Sale _$SaleFromJson(Map<String, dynamic> json) => _Sale(
  saleId: json['saleId'] as String,
  number: (json['number'] as num).toInt(),
  customerId: json['customerId'] as String,
  customerName: json['customerName'] as String,
  sellerId: json['sellerId'] as String,
  status: $enumDecode(
    _$SaleStatusEnumMap,
    json['status'],
    unknownValue: SaleStatus.draft,
  ),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => SaleItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SaleItem>[],
  discountBps: (json['discountBps'] as num).toInt(),
  itemsGross: const MoneyJsonConverter().fromJson(
    json['itemsGross'] as Map<String, dynamic>,
  ),
  discount: const MoneyJsonConverter().fromJson(
    json['discount'] as Map<String, dynamic>,
  ),
  freight: const MoneyJsonConverter().fromJson(
    json['freight'] as Map<String, dynamic>,
  ),
  taxes: const MoneyJsonConverter().fromJson(
    json['taxes'] as Map<String, dynamic>,
  ),
  total: const MoneyJsonConverter().fromJson(
    json['total'] as Map<String, dynamic>,
  ),
  notes: json['notes'] as String?,
  version: (json['version'] as num).toInt(),
  closeRequiresStepUp: json['closeRequiresStepUp'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  closedAt: json['closedAt'] == null
      ? null
      : DateTime.parse(json['closedAt'] as String),
  commissionId: json['commissionId'] as String?,
  canceledAt: json['canceledAt'] == null
      ? null
      : DateTime.parse(json['canceledAt'] as String),
  cancelReason: json['cancelReason'] as String?,
);

Map<String, dynamic> _$SaleToJson(_Sale instance) => <String, dynamic>{
  'saleId': instance.saleId,
  'number': instance.number,
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'sellerId': instance.sellerId,
  'status': _$SaleStatusEnumMap[instance.status]!,
  'items': instance.items,
  'discountBps': instance.discountBps,
  'itemsGross': const MoneyJsonConverter().toJson(instance.itemsGross),
  'discount': const MoneyJsonConverter().toJson(instance.discount),
  'freight': const MoneyJsonConverter().toJson(instance.freight),
  'taxes': const MoneyJsonConverter().toJson(instance.taxes),
  'total': const MoneyJsonConverter().toJson(instance.total),
  'notes': instance.notes,
  'version': instance.version,
  'closeRequiresStepUp': instance.closeRequiresStepUp,
  'createdAt': instance.createdAt.toIso8601String(),
  'closedAt': instance.closedAt?.toIso8601String(),
  'commissionId': instance.commissionId,
  'canceledAt': instance.canceledAt?.toIso8601String(),
  'cancelReason': instance.cancelReason,
};

const _$SaleStatusEnumMap = {
  SaleStatus.draft: 'DRAFT',
  SaleStatus.closed: 'CLOSED',
  SaleStatus.canceled: 'CANCELED',
};

_SaleSummary _$SaleSummaryFromJson(Map<String, dynamic> json) => _SaleSummary(
  saleId: json['saleId'] as String,
  number: (json['number'] as num).toInt(),
  customerId: json['customerId'] as String,
  customerName: json['customerName'] as String,
  sellerId: json['sellerId'] as String,
  status: $enumDecode(
    _$SaleStatusEnumMap,
    json['status'],
    unknownValue: SaleStatus.draft,
  ),
  total: const MoneyJsonConverter().fromJson(
    json['total'] as Map<String, dynamic>,
  ),
  createdAt: DateTime.parse(json['createdAt'] as String),
  closedAt: json['closedAt'] == null
      ? null
      : DateTime.parse(json['closedAt'] as String),
);

Map<String, dynamic> _$SaleSummaryToJson(_SaleSummary instance) =>
    <String, dynamic>{
      'saleId': instance.saleId,
      'number': instance.number,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'sellerId': instance.sellerId,
      'status': _$SaleStatusEnumMap[instance.status]!,
      'total': const MoneyJsonConverter().toJson(instance.total),
      'createdAt': instance.createdAt.toIso8601String(),
      'closedAt': instance.closedAt?.toIso8601String(),
    };
