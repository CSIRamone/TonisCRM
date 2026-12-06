// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Product {

 String get productId; String? get sku; String get name; String get unit;@MoneyJsonConverter() Money get price; int get taxBps; int get version; bool get archived;
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCopyWith<Product> get copyWith => _$ProductCopyWithImpl<Product>(this as Product, _$identity);

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Product&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.price, price) || other.price == price)&&(identical(other.taxBps, taxBps) || other.taxBps == taxBps)&&(identical(other.version, version) || other.version == version)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,sku,name,unit,price,taxBps,version,archived);

@override
String toString() {
  return 'Product(productId: $productId, sku: $sku, name: $name, unit: $unit, price: $price, taxBps: $taxBps, version: $version, archived: $archived)';
}


}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res>  {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) = _$ProductCopyWithImpl;
@useResult
$Res call({
 String productId, String? sku, String name, String unit,@MoneyJsonConverter() Money price, int taxBps, int version, bool archived
});




}
/// @nodoc
class _$ProductCopyWithImpl<$Res>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? sku = freezed,Object? name = null,Object? unit = null,Object? price = null,Object? taxBps = null,Object? version = null,Object? archived = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,taxBps: null == taxBps ? _self.taxBps : taxBps // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Product].
extension ProductPatterns on Product {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Product value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Product value)  $default,){
final _that = this;
switch (_that) {
case _Product():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Product value)?  $default,){
final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String? sku,  String name,  String unit, @MoneyJsonConverter()  Money price,  int taxBps,  int version,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.productId,_that.sku,_that.name,_that.unit,_that.price,_that.taxBps,_that.version,_that.archived);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String? sku,  String name,  String unit, @MoneyJsonConverter()  Money price,  int taxBps,  int version,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _Product():
return $default(_that.productId,_that.sku,_that.name,_that.unit,_that.price,_that.taxBps,_that.version,_that.archived);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String? sku,  String name,  String unit, @MoneyJsonConverter()  Money price,  int taxBps,  int version,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.productId,_that.sku,_that.name,_that.unit,_that.price,_that.taxBps,_that.version,_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Product implements Product {
  const _Product({required this.productId, this.sku, required this.name, required this.unit, @MoneyJsonConverter() required this.price, required this.taxBps, required this.version, required this.archived});
  factory _Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

@override final  String productId;
@override final  String? sku;
@override final  String name;
@override final  String unit;
@override@MoneyJsonConverter() final  Money price;
@override final  int taxBps;
@override final  int version;
@override final  bool archived;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCopyWith<_Product> get copyWith => __$ProductCopyWithImpl<_Product>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Product&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.price, price) || other.price == price)&&(identical(other.taxBps, taxBps) || other.taxBps == taxBps)&&(identical(other.version, version) || other.version == version)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,sku,name,unit,price,taxBps,version,archived);

@override
String toString() {
  return 'Product(productId: $productId, sku: $sku, name: $name, unit: $unit, price: $price, taxBps: $taxBps, version: $version, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) = __$ProductCopyWithImpl;
@override @useResult
$Res call({
 String productId, String? sku, String name, String unit,@MoneyJsonConverter() Money price, int taxBps, int version, bool archived
});




}
/// @nodoc
class __$ProductCopyWithImpl<$Res>
    implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? sku = freezed,Object? name = null,Object? unit = null,Object? price = null,Object? taxBps = null,Object? version = null,Object? archived = null,}) {
  return _then(_Product(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,taxBps: null == taxBps ? _self.taxBps : taxBps // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SaleItem {

 String get productId; String get productName; String get unit; num get quantity;@MoneyJsonConverter() Money get unitPrice; int get taxBps;@MoneyJsonConverter() Money get gross;
/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleItemCopyWith<SaleItem> get copyWith => _$SaleItemCopyWithImpl<SaleItem>(this as SaleItem, _$identity);

  /// Serializes this SaleItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.taxBps, taxBps) || other.taxBps == taxBps)&&(identical(other.gross, gross) || other.gross == gross));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,productName,unit,quantity,unitPrice,taxBps,gross);

@override
String toString() {
  return 'SaleItem(productId: $productId, productName: $productName, unit: $unit, quantity: $quantity, unitPrice: $unitPrice, taxBps: $taxBps, gross: $gross)';
}


}

/// @nodoc
abstract mixin class $SaleItemCopyWith<$Res>  {
  factory $SaleItemCopyWith(SaleItem value, $Res Function(SaleItem) _then) = _$SaleItemCopyWithImpl;
@useResult
$Res call({
 String productId, String productName, String unit, num quantity,@MoneyJsonConverter() Money unitPrice, int taxBps,@MoneyJsonConverter() Money gross
});




}
/// @nodoc
class _$SaleItemCopyWithImpl<$Res>
    implements $SaleItemCopyWith<$Res> {
  _$SaleItemCopyWithImpl(this._self, this._then);

  final SaleItem _self;
  final $Res Function(SaleItem) _then;

/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? productName = null,Object? unit = null,Object? quantity = null,Object? unitPrice = null,Object? taxBps = null,Object? gross = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Money,taxBps: null == taxBps ? _self.taxBps : taxBps // ignore: cast_nullable_to_non_nullable
as int,gross: null == gross ? _self.gross : gross // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [SaleItem].
extension SaleItemPatterns on SaleItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleItem value)  $default,){
final _that = this;
switch (_that) {
case _SaleItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleItem value)?  $default,){
final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String productName,  String unit,  num quantity, @MoneyJsonConverter()  Money unitPrice,  int taxBps, @MoneyJsonConverter()  Money gross)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
return $default(_that.productId,_that.productName,_that.unit,_that.quantity,_that.unitPrice,_that.taxBps,_that.gross);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String productName,  String unit,  num quantity, @MoneyJsonConverter()  Money unitPrice,  int taxBps, @MoneyJsonConverter()  Money gross)  $default,) {final _that = this;
switch (_that) {
case _SaleItem():
return $default(_that.productId,_that.productName,_that.unit,_that.quantity,_that.unitPrice,_that.taxBps,_that.gross);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String productName,  String unit,  num quantity, @MoneyJsonConverter()  Money unitPrice,  int taxBps, @MoneyJsonConverter()  Money gross)?  $default,) {final _that = this;
switch (_that) {
case _SaleItem() when $default != null:
return $default(_that.productId,_that.productName,_that.unit,_that.quantity,_that.unitPrice,_that.taxBps,_that.gross);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaleItem implements SaleItem {
  const _SaleItem({required this.productId, required this.productName, required this.unit, required this.quantity, @MoneyJsonConverter() required this.unitPrice, required this.taxBps, @MoneyJsonConverter() required this.gross});
  factory _SaleItem.fromJson(Map<String, dynamic> json) => _$SaleItemFromJson(json);

@override final  String productId;
@override final  String productName;
@override final  String unit;
@override final  num quantity;
@override@MoneyJsonConverter() final  Money unitPrice;
@override final  int taxBps;
@override@MoneyJsonConverter() final  Money gross;

/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleItemCopyWith<_SaleItem> get copyWith => __$SaleItemCopyWithImpl<_SaleItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaleItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.taxBps, taxBps) || other.taxBps == taxBps)&&(identical(other.gross, gross) || other.gross == gross));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,productName,unit,quantity,unitPrice,taxBps,gross);

@override
String toString() {
  return 'SaleItem(productId: $productId, productName: $productName, unit: $unit, quantity: $quantity, unitPrice: $unitPrice, taxBps: $taxBps, gross: $gross)';
}


}

/// @nodoc
abstract mixin class _$SaleItemCopyWith<$Res> implements $SaleItemCopyWith<$Res> {
  factory _$SaleItemCopyWith(_SaleItem value, $Res Function(_SaleItem) _then) = __$SaleItemCopyWithImpl;
@override @useResult
$Res call({
 String productId, String productName, String unit, num quantity,@MoneyJsonConverter() Money unitPrice, int taxBps,@MoneyJsonConverter() Money gross
});




}
/// @nodoc
class __$SaleItemCopyWithImpl<$Res>
    implements _$SaleItemCopyWith<$Res> {
  __$SaleItemCopyWithImpl(this._self, this._then);

  final _SaleItem _self;
  final $Res Function(_SaleItem) _then;

/// Create a copy of SaleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? productName = null,Object? unit = null,Object? quantity = null,Object? unitPrice = null,Object? taxBps = null,Object? gross = null,}) {
  return _then(_SaleItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Money,taxBps: null == taxBps ? _self.taxBps : taxBps // ignore: cast_nullable_to_non_nullable
as int,gross: null == gross ? _self.gross : gross // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}


/// @nodoc
mixin _$Sale {

 String get saleId; int get number; String get customerId; String get customerName; String get sellerId;@JsonKey(unknownEnumValue: SaleStatus.draft) SaleStatus get status; List<SaleItem> get items; int get discountBps;@MoneyJsonConverter() Money get itemsGross;@MoneyJsonConverter() Money get discount;@MoneyJsonConverter() Money get freight;@MoneyJsonConverter() Money get taxes;@MoneyJsonConverter() Money get total; String? get notes; int get version; bool get closeRequiresStepUp; DateTime get createdAt; DateTime? get closedAt; String? get commissionId; DateTime? get canceledAt; String? get cancelReason;
/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleCopyWith<Sale> get copyWith => _$SaleCopyWithImpl<Sale>(this as Sale, _$identity);

  /// Serializes this Sale to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sale&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.number, number) || other.number == number)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.discountBps, discountBps) || other.discountBps == discountBps)&&(identical(other.itemsGross, itemsGross) || other.itemsGross == itemsGross)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.freight, freight) || other.freight == freight)&&(identical(other.taxes, taxes) || other.taxes == taxes)&&(identical(other.total, total) || other.total == total)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.version, version) || other.version == version)&&(identical(other.closeRequiresStepUp, closeRequiresStepUp) || other.closeRequiresStepUp == closeRequiresStepUp)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.commissionId, commissionId) || other.commissionId == commissionId)&&(identical(other.canceledAt, canceledAt) || other.canceledAt == canceledAt)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,saleId,number,customerId,customerName,sellerId,status,const DeepCollectionEquality().hash(items),discountBps,itemsGross,discount,freight,taxes,total,notes,version,closeRequiresStepUp,createdAt,closedAt,commissionId,canceledAt,cancelReason]);

@override
String toString() {
  return 'Sale(saleId: $saleId, number: $number, customerId: $customerId, customerName: $customerName, sellerId: $sellerId, status: $status, items: $items, discountBps: $discountBps, itemsGross: $itemsGross, discount: $discount, freight: $freight, taxes: $taxes, total: $total, notes: $notes, version: $version, closeRequiresStepUp: $closeRequiresStepUp, createdAt: $createdAt, closedAt: $closedAt, commissionId: $commissionId, canceledAt: $canceledAt, cancelReason: $cancelReason)';
}


}

/// @nodoc
abstract mixin class $SaleCopyWith<$Res>  {
  factory $SaleCopyWith(Sale value, $Res Function(Sale) _then) = _$SaleCopyWithImpl;
@useResult
$Res call({
 String saleId, int number, String customerId, String customerName, String sellerId,@JsonKey(unknownEnumValue: SaleStatus.draft) SaleStatus status, List<SaleItem> items, int discountBps,@MoneyJsonConverter() Money itemsGross,@MoneyJsonConverter() Money discount,@MoneyJsonConverter() Money freight,@MoneyJsonConverter() Money taxes,@MoneyJsonConverter() Money total, String? notes, int version, bool closeRequiresStepUp, DateTime createdAt, DateTime? closedAt, String? commissionId, DateTime? canceledAt, String? cancelReason
});




}
/// @nodoc
class _$SaleCopyWithImpl<$Res>
    implements $SaleCopyWith<$Res> {
  _$SaleCopyWithImpl(this._self, this._then);

  final Sale _self;
  final $Res Function(Sale) _then;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saleId = null,Object? number = null,Object? customerId = null,Object? customerName = null,Object? sellerId = null,Object? status = null,Object? items = null,Object? discountBps = null,Object? itemsGross = null,Object? discount = null,Object? freight = null,Object? taxes = null,Object? total = null,Object? notes = freezed,Object? version = null,Object? closeRequiresStepUp = null,Object? createdAt = null,Object? closedAt = freezed,Object? commissionId = freezed,Object? canceledAt = freezed,Object? cancelReason = freezed,}) {
  return _then(_self.copyWith(
saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SaleStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SaleItem>,discountBps: null == discountBps ? _self.discountBps : discountBps // ignore: cast_nullable_to_non_nullable
as int,itemsGross: null == itemsGross ? _self.itemsGross : itemsGross // ignore: cast_nullable_to_non_nullable
as Money,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as Money,freight: null == freight ? _self.freight : freight // ignore: cast_nullable_to_non_nullable
as Money,taxes: null == taxes ? _self.taxes : taxes // ignore: cast_nullable_to_non_nullable
as Money,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,closeRequiresStepUp: null == closeRequiresStepUp ? _self.closeRequiresStepUp : closeRequiresStepUp // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,commissionId: freezed == commissionId ? _self.commissionId : commissionId // ignore: cast_nullable_to_non_nullable
as String?,canceledAt: freezed == canceledAt ? _self.canceledAt : canceledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Sale].
extension SalePatterns on Sale {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sale value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sale value)  $default,){
final _that = this;
switch (_that) {
case _Sale():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sale value)?  $default,){
final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String saleId,  int number,  String customerId,  String customerName,  String sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft)  SaleStatus status,  List<SaleItem> items,  int discountBps, @MoneyJsonConverter()  Money itemsGross, @MoneyJsonConverter()  Money discount, @MoneyJsonConverter()  Money freight, @MoneyJsonConverter()  Money taxes, @MoneyJsonConverter()  Money total,  String? notes,  int version,  bool closeRequiresStepUp,  DateTime createdAt,  DateTime? closedAt,  String? commissionId,  DateTime? canceledAt,  String? cancelReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that.saleId,_that.number,_that.customerId,_that.customerName,_that.sellerId,_that.status,_that.items,_that.discountBps,_that.itemsGross,_that.discount,_that.freight,_that.taxes,_that.total,_that.notes,_that.version,_that.closeRequiresStepUp,_that.createdAt,_that.closedAt,_that.commissionId,_that.canceledAt,_that.cancelReason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String saleId,  int number,  String customerId,  String customerName,  String sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft)  SaleStatus status,  List<SaleItem> items,  int discountBps, @MoneyJsonConverter()  Money itemsGross, @MoneyJsonConverter()  Money discount, @MoneyJsonConverter()  Money freight, @MoneyJsonConverter()  Money taxes, @MoneyJsonConverter()  Money total,  String? notes,  int version,  bool closeRequiresStepUp,  DateTime createdAt,  DateTime? closedAt,  String? commissionId,  DateTime? canceledAt,  String? cancelReason)  $default,) {final _that = this;
switch (_that) {
case _Sale():
return $default(_that.saleId,_that.number,_that.customerId,_that.customerName,_that.sellerId,_that.status,_that.items,_that.discountBps,_that.itemsGross,_that.discount,_that.freight,_that.taxes,_that.total,_that.notes,_that.version,_that.closeRequiresStepUp,_that.createdAt,_that.closedAt,_that.commissionId,_that.canceledAt,_that.cancelReason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String saleId,  int number,  String customerId,  String customerName,  String sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft)  SaleStatus status,  List<SaleItem> items,  int discountBps, @MoneyJsonConverter()  Money itemsGross, @MoneyJsonConverter()  Money discount, @MoneyJsonConverter()  Money freight, @MoneyJsonConverter()  Money taxes, @MoneyJsonConverter()  Money total,  String? notes,  int version,  bool closeRequiresStepUp,  DateTime createdAt,  DateTime? closedAt,  String? commissionId,  DateTime? canceledAt,  String? cancelReason)?  $default,) {final _that = this;
switch (_that) {
case _Sale() when $default != null:
return $default(_that.saleId,_that.number,_that.customerId,_that.customerName,_that.sellerId,_that.status,_that.items,_that.discountBps,_that.itemsGross,_that.discount,_that.freight,_that.taxes,_that.total,_that.notes,_that.version,_that.closeRequiresStepUp,_that.createdAt,_that.closedAt,_that.commissionId,_that.canceledAt,_that.cancelReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Sale implements Sale {
  const _Sale({required this.saleId, required this.number, required this.customerId, required this.customerName, required this.sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft) required this.status, final  List<SaleItem> items = const <SaleItem>[], required this.discountBps, @MoneyJsonConverter() required this.itemsGross, @MoneyJsonConverter() required this.discount, @MoneyJsonConverter() required this.freight, @MoneyJsonConverter() required this.taxes, @MoneyJsonConverter() required this.total, this.notes, required this.version, required this.closeRequiresStepUp, required this.createdAt, this.closedAt, this.commissionId, this.canceledAt, this.cancelReason}): _items = items;
  factory _Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);

@override final  String saleId;
@override final  int number;
@override final  String customerId;
@override final  String customerName;
@override final  String sellerId;
@override@JsonKey(unknownEnumValue: SaleStatus.draft) final  SaleStatus status;
 final  List<SaleItem> _items;
@override@JsonKey() List<SaleItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int discountBps;
@override@MoneyJsonConverter() final  Money itemsGross;
@override@MoneyJsonConverter() final  Money discount;
@override@MoneyJsonConverter() final  Money freight;
@override@MoneyJsonConverter() final  Money taxes;
@override@MoneyJsonConverter() final  Money total;
@override final  String? notes;
@override final  int version;
@override final  bool closeRequiresStepUp;
@override final  DateTime createdAt;
@override final  DateTime? closedAt;
@override final  String? commissionId;
@override final  DateTime? canceledAt;
@override final  String? cancelReason;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleCopyWith<_Sale> get copyWith => __$SaleCopyWithImpl<_Sale>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sale&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.number, number) || other.number == number)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.discountBps, discountBps) || other.discountBps == discountBps)&&(identical(other.itemsGross, itemsGross) || other.itemsGross == itemsGross)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.freight, freight) || other.freight == freight)&&(identical(other.taxes, taxes) || other.taxes == taxes)&&(identical(other.total, total) || other.total == total)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.version, version) || other.version == version)&&(identical(other.closeRequiresStepUp, closeRequiresStepUp) || other.closeRequiresStepUp == closeRequiresStepUp)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.commissionId, commissionId) || other.commissionId == commissionId)&&(identical(other.canceledAt, canceledAt) || other.canceledAt == canceledAt)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,saleId,number,customerId,customerName,sellerId,status,const DeepCollectionEquality().hash(_items),discountBps,itemsGross,discount,freight,taxes,total,notes,version,closeRequiresStepUp,createdAt,closedAt,commissionId,canceledAt,cancelReason]);

@override
String toString() {
  return 'Sale(saleId: $saleId, number: $number, customerId: $customerId, customerName: $customerName, sellerId: $sellerId, status: $status, items: $items, discountBps: $discountBps, itemsGross: $itemsGross, discount: $discount, freight: $freight, taxes: $taxes, total: $total, notes: $notes, version: $version, closeRequiresStepUp: $closeRequiresStepUp, createdAt: $createdAt, closedAt: $closedAt, commissionId: $commissionId, canceledAt: $canceledAt, cancelReason: $cancelReason)';
}


}

/// @nodoc
abstract mixin class _$SaleCopyWith<$Res> implements $SaleCopyWith<$Res> {
  factory _$SaleCopyWith(_Sale value, $Res Function(_Sale) _then) = __$SaleCopyWithImpl;
@override @useResult
$Res call({
 String saleId, int number, String customerId, String customerName, String sellerId,@JsonKey(unknownEnumValue: SaleStatus.draft) SaleStatus status, List<SaleItem> items, int discountBps,@MoneyJsonConverter() Money itemsGross,@MoneyJsonConverter() Money discount,@MoneyJsonConverter() Money freight,@MoneyJsonConverter() Money taxes,@MoneyJsonConverter() Money total, String? notes, int version, bool closeRequiresStepUp, DateTime createdAt, DateTime? closedAt, String? commissionId, DateTime? canceledAt, String? cancelReason
});




}
/// @nodoc
class __$SaleCopyWithImpl<$Res>
    implements _$SaleCopyWith<$Res> {
  __$SaleCopyWithImpl(this._self, this._then);

  final _Sale _self;
  final $Res Function(_Sale) _then;

/// Create a copy of Sale
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saleId = null,Object? number = null,Object? customerId = null,Object? customerName = null,Object? sellerId = null,Object? status = null,Object? items = null,Object? discountBps = null,Object? itemsGross = null,Object? discount = null,Object? freight = null,Object? taxes = null,Object? total = null,Object? notes = freezed,Object? version = null,Object? closeRequiresStepUp = null,Object? createdAt = null,Object? closedAt = freezed,Object? commissionId = freezed,Object? canceledAt = freezed,Object? cancelReason = freezed,}) {
  return _then(_Sale(
saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SaleStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SaleItem>,discountBps: null == discountBps ? _self.discountBps : discountBps // ignore: cast_nullable_to_non_nullable
as int,itemsGross: null == itemsGross ? _self.itemsGross : itemsGross // ignore: cast_nullable_to_non_nullable
as Money,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as Money,freight: null == freight ? _self.freight : freight // ignore: cast_nullable_to_non_nullable
as Money,taxes: null == taxes ? _self.taxes : taxes // ignore: cast_nullable_to_non_nullable
as Money,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,closeRequiresStepUp: null == closeRequiresStepUp ? _self.closeRequiresStepUp : closeRequiresStepUp // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,commissionId: freezed == commissionId ? _self.commissionId : commissionId // ignore: cast_nullable_to_non_nullable
as String?,canceledAt: freezed == canceledAt ? _self.canceledAt : canceledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SaleSummary {

 String get saleId; int get number; String get customerId; String get customerName; String get sellerId;@JsonKey(unknownEnumValue: SaleStatus.draft) SaleStatus get status;@MoneyJsonConverter() Money get total; DateTime get createdAt; DateTime? get closedAt;
/// Create a copy of SaleSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleSummaryCopyWith<SaleSummary> get copyWith => _$SaleSummaryCopyWithImpl<SaleSummary>(this as SaleSummary, _$identity);

  /// Serializes this SaleSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleSummary&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.number, number) || other.number == number)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.total, total) || other.total == total)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,saleId,number,customerId,customerName,sellerId,status,total,createdAt,closedAt);

@override
String toString() {
  return 'SaleSummary(saleId: $saleId, number: $number, customerId: $customerId, customerName: $customerName, sellerId: $sellerId, status: $status, total: $total, createdAt: $createdAt, closedAt: $closedAt)';
}


}

/// @nodoc
abstract mixin class $SaleSummaryCopyWith<$Res>  {
  factory $SaleSummaryCopyWith(SaleSummary value, $Res Function(SaleSummary) _then) = _$SaleSummaryCopyWithImpl;
@useResult
$Res call({
 String saleId, int number, String customerId, String customerName, String sellerId,@JsonKey(unknownEnumValue: SaleStatus.draft) SaleStatus status,@MoneyJsonConverter() Money total, DateTime createdAt, DateTime? closedAt
});




}
/// @nodoc
class _$SaleSummaryCopyWithImpl<$Res>
    implements $SaleSummaryCopyWith<$Res> {
  _$SaleSummaryCopyWithImpl(this._self, this._then);

  final SaleSummary _self;
  final $Res Function(SaleSummary) _then;

/// Create a copy of SaleSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saleId = null,Object? number = null,Object? customerId = null,Object? customerName = null,Object? sellerId = null,Object? status = null,Object? total = null,Object? createdAt = null,Object? closedAt = freezed,}) {
  return _then(_self.copyWith(
saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SaleStatus,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SaleSummary].
extension SaleSummaryPatterns on SaleSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleSummary value)  $default,){
final _that = this;
switch (_that) {
case _SaleSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SaleSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String saleId,  int number,  String customerId,  String customerName,  String sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft)  SaleStatus status, @MoneyJsonConverter()  Money total,  DateTime createdAt,  DateTime? closedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleSummary() when $default != null:
return $default(_that.saleId,_that.number,_that.customerId,_that.customerName,_that.sellerId,_that.status,_that.total,_that.createdAt,_that.closedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String saleId,  int number,  String customerId,  String customerName,  String sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft)  SaleStatus status, @MoneyJsonConverter()  Money total,  DateTime createdAt,  DateTime? closedAt)  $default,) {final _that = this;
switch (_that) {
case _SaleSummary():
return $default(_that.saleId,_that.number,_that.customerId,_that.customerName,_that.sellerId,_that.status,_that.total,_that.createdAt,_that.closedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String saleId,  int number,  String customerId,  String customerName,  String sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft)  SaleStatus status, @MoneyJsonConverter()  Money total,  DateTime createdAt,  DateTime? closedAt)?  $default,) {final _that = this;
switch (_that) {
case _SaleSummary() when $default != null:
return $default(_that.saleId,_that.number,_that.customerId,_that.customerName,_that.sellerId,_that.status,_that.total,_that.createdAt,_that.closedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaleSummary implements SaleSummary {
  const _SaleSummary({required this.saleId, required this.number, required this.customerId, required this.customerName, required this.sellerId, @JsonKey(unknownEnumValue: SaleStatus.draft) required this.status, @MoneyJsonConverter() required this.total, required this.createdAt, this.closedAt});
  factory _SaleSummary.fromJson(Map<String, dynamic> json) => _$SaleSummaryFromJson(json);

@override final  String saleId;
@override final  int number;
@override final  String customerId;
@override final  String customerName;
@override final  String sellerId;
@override@JsonKey(unknownEnumValue: SaleStatus.draft) final  SaleStatus status;
@override@MoneyJsonConverter() final  Money total;
@override final  DateTime createdAt;
@override final  DateTime? closedAt;

/// Create a copy of SaleSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleSummaryCopyWith<_SaleSummary> get copyWith => __$SaleSummaryCopyWithImpl<_SaleSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaleSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleSummary&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.number, number) || other.number == number)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.total, total) || other.total == total)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,saleId,number,customerId,customerName,sellerId,status,total,createdAt,closedAt);

@override
String toString() {
  return 'SaleSummary(saleId: $saleId, number: $number, customerId: $customerId, customerName: $customerName, sellerId: $sellerId, status: $status, total: $total, createdAt: $createdAt, closedAt: $closedAt)';
}


}

/// @nodoc
abstract mixin class _$SaleSummaryCopyWith<$Res> implements $SaleSummaryCopyWith<$Res> {
  factory _$SaleSummaryCopyWith(_SaleSummary value, $Res Function(_SaleSummary) _then) = __$SaleSummaryCopyWithImpl;
@override @useResult
$Res call({
 String saleId, int number, String customerId, String customerName, String sellerId,@JsonKey(unknownEnumValue: SaleStatus.draft) SaleStatus status,@MoneyJsonConverter() Money total, DateTime createdAt, DateTime? closedAt
});




}
/// @nodoc
class __$SaleSummaryCopyWithImpl<$Res>
    implements _$SaleSummaryCopyWith<$Res> {
  __$SaleSummaryCopyWithImpl(this._self, this._then);

  final _SaleSummary _self;
  final $Res Function(_SaleSummary) _then;

/// Create a copy of SaleSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saleId = null,Object? number = null,Object? customerId = null,Object? customerName = null,Object? sellerId = null,Object? status = null,Object? total = null,Object? createdAt = null,Object? closedAt = freezed,}) {
  return _then(_SaleSummary(
saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SaleStatus,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
