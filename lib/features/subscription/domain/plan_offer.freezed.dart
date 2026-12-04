// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_offer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlanPrice {

 String get priceId; BillingCycle get cycle;@MoneyJsonConverter() Money get amount;
/// Create a copy of PlanPrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanPriceCopyWith<PlanPrice> get copyWith => _$PlanPriceCopyWithImpl<PlanPrice>(this as PlanPrice, _$identity);

  /// Serializes this PlanPrice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanPrice&&(identical(other.priceId, priceId) || other.priceId == priceId)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,priceId,cycle,amount);

@override
String toString() {
  return 'PlanPrice(priceId: $priceId, cycle: $cycle, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $PlanPriceCopyWith<$Res>  {
  factory $PlanPriceCopyWith(PlanPrice value, $Res Function(PlanPrice) _then) = _$PlanPriceCopyWithImpl;
@useResult
$Res call({
 String priceId, BillingCycle cycle,@MoneyJsonConverter() Money amount
});




}
/// @nodoc
class _$PlanPriceCopyWithImpl<$Res>
    implements $PlanPriceCopyWith<$Res> {
  _$PlanPriceCopyWithImpl(this._self, this._then);

  final PlanPrice _self;
  final $Res Function(PlanPrice) _then;

/// Create a copy of PlanPrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceId = null,Object? cycle = null,Object? amount = null,}) {
  return _then(_self.copyWith(
priceId: null == priceId ? _self.priceId : priceId // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanPrice].
extension PlanPricePatterns on PlanPrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanPrice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanPrice value)  $default,){
final _that = this;
switch (_that) {
case _PlanPrice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanPrice value)?  $default,){
final _that = this;
switch (_that) {
case _PlanPrice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String priceId,  BillingCycle cycle, @MoneyJsonConverter()  Money amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanPrice() when $default != null:
return $default(_that.priceId,_that.cycle,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String priceId,  BillingCycle cycle, @MoneyJsonConverter()  Money amount)  $default,) {final _that = this;
switch (_that) {
case _PlanPrice():
return $default(_that.priceId,_that.cycle,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String priceId,  BillingCycle cycle, @MoneyJsonConverter()  Money amount)?  $default,) {final _that = this;
switch (_that) {
case _PlanPrice() when $default != null:
return $default(_that.priceId,_that.cycle,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanPrice implements PlanPrice {
  const _PlanPrice({required this.priceId, required this.cycle, @MoneyJsonConverter() required this.amount});
  factory _PlanPrice.fromJson(Map<String, dynamic> json) => _$PlanPriceFromJson(json);

@override final  String priceId;
@override final  BillingCycle cycle;
@override@MoneyJsonConverter() final  Money amount;

/// Create a copy of PlanPrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanPriceCopyWith<_PlanPrice> get copyWith => __$PlanPriceCopyWithImpl<_PlanPrice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanPriceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanPrice&&(identical(other.priceId, priceId) || other.priceId == priceId)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,priceId,cycle,amount);

@override
String toString() {
  return 'PlanPrice(priceId: $priceId, cycle: $cycle, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$PlanPriceCopyWith<$Res> implements $PlanPriceCopyWith<$Res> {
  factory _$PlanPriceCopyWith(_PlanPrice value, $Res Function(_PlanPrice) _then) = __$PlanPriceCopyWithImpl;
@override @useResult
$Res call({
 String priceId, BillingCycle cycle,@MoneyJsonConverter() Money amount
});




}
/// @nodoc
class __$PlanPriceCopyWithImpl<$Res>
    implements _$PlanPriceCopyWith<$Res> {
  __$PlanPriceCopyWithImpl(this._self, this._then);

  final _PlanPrice _self;
  final $Res Function(_PlanPrice) _then;

/// Create a copy of PlanPrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceId = null,Object? cycle = null,Object? amount = null,}) {
  return _then(_PlanPrice(
priceId: null == priceId ? _self.priceId : priceId // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}


/// @nodoc
mixin _$PlanOffer {

 String get code; int get seatLimit; List<PlanPrice> get prices;
/// Create a copy of PlanOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanOfferCopyWith<PlanOffer> get copyWith => _$PlanOfferCopyWithImpl<PlanOffer>(this as PlanOffer, _$identity);

  /// Serializes this PlanOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanOffer&&(identical(other.code, code) || other.code == code)&&(identical(other.seatLimit, seatLimit) || other.seatLimit == seatLimit)&&const DeepCollectionEquality().equals(other.prices, prices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,seatLimit,const DeepCollectionEquality().hash(prices));

@override
String toString() {
  return 'PlanOffer(code: $code, seatLimit: $seatLimit, prices: $prices)';
}


}

/// @nodoc
abstract mixin class $PlanOfferCopyWith<$Res>  {
  factory $PlanOfferCopyWith(PlanOffer value, $Res Function(PlanOffer) _then) = _$PlanOfferCopyWithImpl;
@useResult
$Res call({
 String code, int seatLimit, List<PlanPrice> prices
});




}
/// @nodoc
class _$PlanOfferCopyWithImpl<$Res>
    implements $PlanOfferCopyWith<$Res> {
  _$PlanOfferCopyWithImpl(this._self, this._then);

  final PlanOffer _self;
  final $Res Function(PlanOffer) _then;

/// Create a copy of PlanOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? seatLimit = null,Object? prices = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,seatLimit: null == seatLimit ? _self.seatLimit : seatLimit // ignore: cast_nullable_to_non_nullable
as int,prices: null == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as List<PlanPrice>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanOffer].
extension PlanOfferPatterns on PlanOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanOffer value)  $default,){
final _that = this;
switch (_that) {
case _PlanOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanOffer value)?  $default,){
final _that = this;
switch (_that) {
case _PlanOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  int seatLimit,  List<PlanPrice> prices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanOffer() when $default != null:
return $default(_that.code,_that.seatLimit,_that.prices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  int seatLimit,  List<PlanPrice> prices)  $default,) {final _that = this;
switch (_that) {
case _PlanOffer():
return $default(_that.code,_that.seatLimit,_that.prices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  int seatLimit,  List<PlanPrice> prices)?  $default,) {final _that = this;
switch (_that) {
case _PlanOffer() when $default != null:
return $default(_that.code,_that.seatLimit,_that.prices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanOffer extends PlanOffer {
  const _PlanOffer({required this.code, required this.seatLimit, required final  List<PlanPrice> prices}): _prices = prices,super._();
  factory _PlanOffer.fromJson(Map<String, dynamic> json) => _$PlanOfferFromJson(json);

@override final  String code;
@override final  int seatLimit;
 final  List<PlanPrice> _prices;
@override List<PlanPrice> get prices {
  if (_prices is EqualUnmodifiableListView) return _prices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prices);
}


/// Create a copy of PlanOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanOfferCopyWith<_PlanOffer> get copyWith => __$PlanOfferCopyWithImpl<_PlanOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanOfferToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanOffer&&(identical(other.code, code) || other.code == code)&&(identical(other.seatLimit, seatLimit) || other.seatLimit == seatLimit)&&const DeepCollectionEquality().equals(other._prices, _prices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,seatLimit,const DeepCollectionEquality().hash(_prices));

@override
String toString() {
  return 'PlanOffer(code: $code, seatLimit: $seatLimit, prices: $prices)';
}


}

/// @nodoc
abstract mixin class _$PlanOfferCopyWith<$Res> implements $PlanOfferCopyWith<$Res> {
  factory _$PlanOfferCopyWith(_PlanOffer value, $Res Function(_PlanOffer) _then) = __$PlanOfferCopyWithImpl;
@override @useResult
$Res call({
 String code, int seatLimit, List<PlanPrice> prices
});




}
/// @nodoc
class __$PlanOfferCopyWithImpl<$Res>
    implements _$PlanOfferCopyWith<$Res> {
  __$PlanOfferCopyWithImpl(this._self, this._then);

  final _PlanOffer _self;
  final $Res Function(_PlanOffer) _then;

/// Create a copy of PlanOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? seatLimit = null,Object? prices = null,}) {
  return _then(_PlanOffer(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,seatLimit: null == seatLimit ? _self.seatLimit : seatLimit // ignore: cast_nullable_to_non_nullable
as int,prices: null == prices ? _self._prices : prices // ignore: cast_nullable_to_non_nullable
as List<PlanPrice>,
  ));
}


}

// dart format on
