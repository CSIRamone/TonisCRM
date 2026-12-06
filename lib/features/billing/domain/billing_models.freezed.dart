// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'billing_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Proration {

 int get remainingDays; int get periodDays; DateTime get periodEnd;
/// Create a copy of Proration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProrationCopyWith<Proration> get copyWith => _$ProrationCopyWithImpl<Proration>(this as Proration, _$identity);

  /// Serializes this Proration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Proration&&(identical(other.remainingDays, remainingDays) || other.remainingDays == remainingDays)&&(identical(other.periodDays, periodDays) || other.periodDays == periodDays)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,remainingDays,periodDays,periodEnd);

@override
String toString() {
  return 'Proration(remainingDays: $remainingDays, periodDays: $periodDays, periodEnd: $periodEnd)';
}


}

/// @nodoc
abstract mixin class $ProrationCopyWith<$Res>  {
  factory $ProrationCopyWith(Proration value, $Res Function(Proration) _then) = _$ProrationCopyWithImpl;
@useResult
$Res call({
 int remainingDays, int periodDays, DateTime periodEnd
});




}
/// @nodoc
class _$ProrationCopyWithImpl<$Res>
    implements $ProrationCopyWith<$Res> {
  _$ProrationCopyWithImpl(this._self, this._then);

  final Proration _self;
  final $Res Function(Proration) _then;

/// Create a copy of Proration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? remainingDays = null,Object? periodDays = null,Object? periodEnd = null,}) {
  return _then(_self.copyWith(
remainingDays: null == remainingDays ? _self.remainingDays : remainingDays // ignore: cast_nullable_to_non_nullable
as int,periodDays: null == periodDays ? _self.periodDays : periodDays // ignore: cast_nullable_to_non_nullable
as int,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Proration].
extension ProrationPatterns on Proration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Proration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Proration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Proration value)  $default,){
final _that = this;
switch (_that) {
case _Proration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Proration value)?  $default,){
final _that = this;
switch (_that) {
case _Proration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int remainingDays,  int periodDays,  DateTime periodEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Proration() when $default != null:
return $default(_that.remainingDays,_that.periodDays,_that.periodEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int remainingDays,  int periodDays,  DateTime periodEnd)  $default,) {final _that = this;
switch (_that) {
case _Proration():
return $default(_that.remainingDays,_that.periodDays,_that.periodEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int remainingDays,  int periodDays,  DateTime periodEnd)?  $default,) {final _that = this;
switch (_that) {
case _Proration() when $default != null:
return $default(_that.remainingDays,_that.periodDays,_that.periodEnd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Proration implements Proration {
  const _Proration({required this.remainingDays, required this.periodDays, required this.periodEnd});
  factory _Proration.fromJson(Map<String, dynamic> json) => _$ProrationFromJson(json);

@override final  int remainingDays;
@override final  int periodDays;
@override final  DateTime periodEnd;

/// Create a copy of Proration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProrationCopyWith<_Proration> get copyWith => __$ProrationCopyWithImpl<_Proration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProrationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Proration&&(identical(other.remainingDays, remainingDays) || other.remainingDays == remainingDays)&&(identical(other.periodDays, periodDays) || other.periodDays == periodDays)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,remainingDays,periodDays,periodEnd);

@override
String toString() {
  return 'Proration(remainingDays: $remainingDays, periodDays: $periodDays, periodEnd: $periodEnd)';
}


}

/// @nodoc
abstract mixin class _$ProrationCopyWith<$Res> implements $ProrationCopyWith<$Res> {
  factory _$ProrationCopyWith(_Proration value, $Res Function(_Proration) _then) = __$ProrationCopyWithImpl;
@override @useResult
$Res call({
 int remainingDays, int periodDays, DateTime periodEnd
});




}
/// @nodoc
class __$ProrationCopyWithImpl<$Res>
    implements _$ProrationCopyWith<$Res> {
  __$ProrationCopyWithImpl(this._self, this._then);

  final _Proration _self;
  final $Res Function(_Proration) _then;

/// Create a copy of Proration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? remainingDays = null,Object? periodDays = null,Object? periodEnd = null,}) {
  return _then(_Proration(
remainingDays: null == remainingDays ? _self.remainingDays : remainingDays // ignore: cast_nullable_to_non_nullable
as int,periodDays: null == periodDays ? _self.periodDays : periodDays // ignore: cast_nullable_to_non_nullable
as int,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$Quote {

 String get quoteId;@JsonKey(unknownEnumValue: ChargeKind.period) ChargeKind get kind; String get planCode; BillingCycle get cycle;@MoneyJsonConverter() Money get amount; DateTime get expiresAt; Proration? get proration;
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteCopyWith<Quote> get copyWith => _$QuoteCopyWithImpl<Quote>(this as Quote, _$identity);

  /// Serializes this Quote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quote&&(identical(other.quoteId, quoteId) || other.quoteId == quoteId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.proration, proration) || other.proration == proration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quoteId,kind,planCode,cycle,amount,expiresAt,proration);

@override
String toString() {
  return 'Quote(quoteId: $quoteId, kind: $kind, planCode: $planCode, cycle: $cycle, amount: $amount, expiresAt: $expiresAt, proration: $proration)';
}


}

/// @nodoc
abstract mixin class $QuoteCopyWith<$Res>  {
  factory $QuoteCopyWith(Quote value, $Res Function(Quote) _then) = _$QuoteCopyWithImpl;
@useResult
$Res call({
 String quoteId,@JsonKey(unknownEnumValue: ChargeKind.period) ChargeKind kind, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime expiresAt, Proration? proration
});


$ProrationCopyWith<$Res>? get proration;

}
/// @nodoc
class _$QuoteCopyWithImpl<$Res>
    implements $QuoteCopyWith<$Res> {
  _$QuoteCopyWithImpl(this._self, this._then);

  final Quote _self;
  final $Res Function(Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quoteId = null,Object? kind = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? expiresAt = null,Object? proration = freezed,}) {
  return _then(_self.copyWith(
quoteId: null == quoteId ? _self.quoteId : quoteId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ChargeKind,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,proration: freezed == proration ? _self.proration : proration // ignore: cast_nullable_to_non_nullable
as Proration?,
  ));
}
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProrationCopyWith<$Res>? get proration {
    if (_self.proration == null) {
    return null;
  }

  return $ProrationCopyWith<$Res>(_self.proration!, (value) {
    return _then(_self.copyWith(proration: value));
  });
}
}


/// Adds pattern-matching-related methods to [Quote].
extension QuotePatterns on Quote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quote value)  $default,){
final _that = this;
switch (_that) {
case _Quote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quote value)?  $default,){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String quoteId, @JsonKey(unknownEnumValue: ChargeKind.period)  ChargeKind kind,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime expiresAt,  Proration? proration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.quoteId,_that.kind,_that.planCode,_that.cycle,_that.amount,_that.expiresAt,_that.proration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String quoteId, @JsonKey(unknownEnumValue: ChargeKind.period)  ChargeKind kind,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime expiresAt,  Proration? proration)  $default,) {final _that = this;
switch (_that) {
case _Quote():
return $default(_that.quoteId,_that.kind,_that.planCode,_that.cycle,_that.amount,_that.expiresAt,_that.proration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String quoteId, @JsonKey(unknownEnumValue: ChargeKind.period)  ChargeKind kind,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime expiresAt,  Proration? proration)?  $default,) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.quoteId,_that.kind,_that.planCode,_that.cycle,_that.amount,_that.expiresAt,_that.proration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Quote implements Quote {
  const _Quote({required this.quoteId, @JsonKey(unknownEnumValue: ChargeKind.period) this.kind = ChargeKind.period, required this.planCode, required this.cycle, @MoneyJsonConverter() required this.amount, required this.expiresAt, this.proration});
  factory _Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);

@override final  String quoteId;
@override@JsonKey(unknownEnumValue: ChargeKind.period) final  ChargeKind kind;
@override final  String planCode;
@override final  BillingCycle cycle;
@override@MoneyJsonConverter() final  Money amount;
@override final  DateTime expiresAt;
@override final  Proration? proration;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteCopyWith<_Quote> get copyWith => __$QuoteCopyWithImpl<_Quote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quote&&(identical(other.quoteId, quoteId) || other.quoteId == quoteId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.proration, proration) || other.proration == proration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quoteId,kind,planCode,cycle,amount,expiresAt,proration);

@override
String toString() {
  return 'Quote(quoteId: $quoteId, kind: $kind, planCode: $planCode, cycle: $cycle, amount: $amount, expiresAt: $expiresAt, proration: $proration)';
}


}

/// @nodoc
abstract mixin class _$QuoteCopyWith<$Res> implements $QuoteCopyWith<$Res> {
  factory _$QuoteCopyWith(_Quote value, $Res Function(_Quote) _then) = __$QuoteCopyWithImpl;
@override @useResult
$Res call({
 String quoteId,@JsonKey(unknownEnumValue: ChargeKind.period) ChargeKind kind, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime expiresAt, Proration? proration
});


@override $ProrationCopyWith<$Res>? get proration;

}
/// @nodoc
class __$QuoteCopyWithImpl<$Res>
    implements _$QuoteCopyWith<$Res> {
  __$QuoteCopyWithImpl(this._self, this._then);

  final _Quote _self;
  final $Res Function(_Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quoteId = null,Object? kind = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? expiresAt = null,Object? proration = freezed,}) {
  return _then(_Quote(
quoteId: null == quoteId ? _self.quoteId : quoteId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ChargeKind,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,proration: freezed == proration ? _self.proration : proration // ignore: cast_nullable_to_non_nullable
as Proration?,
  ));
}

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProrationCopyWith<$Res>? get proration {
    if (_self.proration == null) {
    return null;
  }

  return $ProrationCopyWith<$Res>(_self.proration!, (value) {
    return _then(_self.copyWith(proration: value));
  });
}
}


/// @nodoc
mixin _$PixData {

 String? get qrCode; String? get qrCodeBase64; String? get ticketUrl;
/// Create a copy of PixData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PixDataCopyWith<PixData> get copyWith => _$PixDataCopyWithImpl<PixData>(this as PixData, _$identity);

  /// Serializes this PixData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PixData&&(identical(other.qrCode, qrCode) || other.qrCode == qrCode)&&(identical(other.qrCodeBase64, qrCodeBase64) || other.qrCodeBase64 == qrCodeBase64)&&(identical(other.ticketUrl, ticketUrl) || other.ticketUrl == ticketUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCode,qrCodeBase64,ticketUrl);

@override
String toString() {
  return 'PixData(qrCode: $qrCode, qrCodeBase64: $qrCodeBase64, ticketUrl: $ticketUrl)';
}


}

/// @nodoc
abstract mixin class $PixDataCopyWith<$Res>  {
  factory $PixDataCopyWith(PixData value, $Res Function(PixData) _then) = _$PixDataCopyWithImpl;
@useResult
$Res call({
 String? qrCode, String? qrCodeBase64, String? ticketUrl
});




}
/// @nodoc
class _$PixDataCopyWithImpl<$Res>
    implements $PixDataCopyWith<$Res> {
  _$PixDataCopyWithImpl(this._self, this._then);

  final PixData _self;
  final $Res Function(PixData) _then;

/// Create a copy of PixData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qrCode = freezed,Object? qrCodeBase64 = freezed,Object? ticketUrl = freezed,}) {
  return _then(_self.copyWith(
qrCode: freezed == qrCode ? _self.qrCode : qrCode // ignore: cast_nullable_to_non_nullable
as String?,qrCodeBase64: freezed == qrCodeBase64 ? _self.qrCodeBase64 : qrCodeBase64 // ignore: cast_nullable_to_non_nullable
as String?,ticketUrl: freezed == ticketUrl ? _self.ticketUrl : ticketUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PixData].
extension PixDataPatterns on PixData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PixData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PixData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PixData value)  $default,){
final _that = this;
switch (_that) {
case _PixData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PixData value)?  $default,){
final _that = this;
switch (_that) {
case _PixData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? qrCode,  String? qrCodeBase64,  String? ticketUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PixData() when $default != null:
return $default(_that.qrCode,_that.qrCodeBase64,_that.ticketUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? qrCode,  String? qrCodeBase64,  String? ticketUrl)  $default,) {final _that = this;
switch (_that) {
case _PixData():
return $default(_that.qrCode,_that.qrCodeBase64,_that.ticketUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? qrCode,  String? qrCodeBase64,  String? ticketUrl)?  $default,) {final _that = this;
switch (_that) {
case _PixData() when $default != null:
return $default(_that.qrCode,_that.qrCodeBase64,_that.ticketUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PixData implements PixData {
  const _PixData({this.qrCode, this.qrCodeBase64, this.ticketUrl});
  factory _PixData.fromJson(Map<String, dynamic> json) => _$PixDataFromJson(json);

@override final  String? qrCode;
@override final  String? qrCodeBase64;
@override final  String? ticketUrl;

/// Create a copy of PixData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PixDataCopyWith<_PixData> get copyWith => __$PixDataCopyWithImpl<_PixData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PixDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PixData&&(identical(other.qrCode, qrCode) || other.qrCode == qrCode)&&(identical(other.qrCodeBase64, qrCodeBase64) || other.qrCodeBase64 == qrCodeBase64)&&(identical(other.ticketUrl, ticketUrl) || other.ticketUrl == ticketUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCode,qrCodeBase64,ticketUrl);

@override
String toString() {
  return 'PixData(qrCode: $qrCode, qrCodeBase64: $qrCodeBase64, ticketUrl: $ticketUrl)';
}


}

/// @nodoc
abstract mixin class _$PixDataCopyWith<$Res> implements $PixDataCopyWith<$Res> {
  factory _$PixDataCopyWith(_PixData value, $Res Function(_PixData) _then) = __$PixDataCopyWithImpl;
@override @useResult
$Res call({
 String? qrCode, String? qrCodeBase64, String? ticketUrl
});




}
/// @nodoc
class __$PixDataCopyWithImpl<$Res>
    implements _$PixDataCopyWith<$Res> {
  __$PixDataCopyWithImpl(this._self, this._then);

  final _PixData _self;
  final $Res Function(_PixData) _then;

/// Create a copy of PixData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qrCode = freezed,Object? qrCodeBase64 = freezed,Object? ticketUrl = freezed,}) {
  return _then(_PixData(
qrCode: freezed == qrCode ? _self.qrCode : qrCode // ignore: cast_nullable_to_non_nullable
as String?,qrCodeBase64: freezed == qrCodeBase64 ? _self.qrCodeBase64 : qrCodeBase64 // ignore: cast_nullable_to_non_nullable
as String?,ticketUrl: freezed == ticketUrl ? _self.ticketUrl : ticketUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Invoice {

 String get invoiceId; int get number;@JsonKey(unknownEnumValue: InvoiceStatus.unknown) InvoiceStatus get status;@JsonKey(unknownEnumValue: ChargeKind.period) ChargeKind get kind; String get planCode; BillingCycle get cycle;@MoneyJsonConverter() Money get amount; DateTime get createdAt; DateTime get expiresAt; DateTime? get paidAt; DateTime? get periodStart; DateTime? get periodEnd; PixData? get pix;
/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceCopyWith<Invoice> get copyWith => _$InvoiceCopyWithImpl<Invoice>(this as Invoice, _$identity);

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Invoice&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.pix, pix) || other.pix == pix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoiceId,number,status,kind,planCode,cycle,amount,createdAt,expiresAt,paidAt,periodStart,periodEnd,pix);

@override
String toString() {
  return 'Invoice(invoiceId: $invoiceId, number: $number, status: $status, kind: $kind, planCode: $planCode, cycle: $cycle, amount: $amount, createdAt: $createdAt, expiresAt: $expiresAt, paidAt: $paidAt, periodStart: $periodStart, periodEnd: $periodEnd, pix: $pix)';
}


}

/// @nodoc
abstract mixin class $InvoiceCopyWith<$Res>  {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) _then) = _$InvoiceCopyWithImpl;
@useResult
$Res call({
 String invoiceId, int number,@JsonKey(unknownEnumValue: InvoiceStatus.unknown) InvoiceStatus status,@JsonKey(unknownEnumValue: ChargeKind.period) ChargeKind kind, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime createdAt, DateTime expiresAt, DateTime? paidAt, DateTime? periodStart, DateTime? periodEnd, PixData? pix
});


$PixDataCopyWith<$Res>? get pix;

}
/// @nodoc
class _$InvoiceCopyWithImpl<$Res>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._self, this._then);

  final Invoice _self;
  final $Res Function(Invoice) _then;

/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invoiceId = null,Object? number = null,Object? status = null,Object? kind = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? createdAt = null,Object? expiresAt = null,Object? paidAt = freezed,Object? periodStart = freezed,Object? periodEnd = freezed,Object? pix = freezed,}) {
  return _then(_self.copyWith(
invoiceId: null == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceStatus,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ChargeKind,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,periodEnd: freezed == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,pix: freezed == pix ? _self.pix : pix // ignore: cast_nullable_to_non_nullable
as PixData?,
  ));
}
/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PixDataCopyWith<$Res>? get pix {
    if (_self.pix == null) {
    return null;
  }

  return $PixDataCopyWith<$Res>(_self.pix!, (value) {
    return _then(_self.copyWith(pix: value));
  });
}
}


/// Adds pattern-matching-related methods to [Invoice].
extension InvoicePatterns on Invoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Invoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Invoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Invoice value)  $default,){
final _that = this;
switch (_that) {
case _Invoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Invoice value)?  $default,){
final _that = this;
switch (_that) {
case _Invoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String invoiceId,  int number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown)  InvoiceStatus status, @JsonKey(unknownEnumValue: ChargeKind.period)  ChargeKind kind,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime createdAt,  DateTime expiresAt,  DateTime? paidAt,  DateTime? periodStart,  DateTime? periodEnd,  PixData? pix)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Invoice() when $default != null:
return $default(_that.invoiceId,_that.number,_that.status,_that.kind,_that.planCode,_that.cycle,_that.amount,_that.createdAt,_that.expiresAt,_that.paidAt,_that.periodStart,_that.periodEnd,_that.pix);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String invoiceId,  int number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown)  InvoiceStatus status, @JsonKey(unknownEnumValue: ChargeKind.period)  ChargeKind kind,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime createdAt,  DateTime expiresAt,  DateTime? paidAt,  DateTime? periodStart,  DateTime? periodEnd,  PixData? pix)  $default,) {final _that = this;
switch (_that) {
case _Invoice():
return $default(_that.invoiceId,_that.number,_that.status,_that.kind,_that.planCode,_that.cycle,_that.amount,_that.createdAt,_that.expiresAt,_that.paidAt,_that.periodStart,_that.periodEnd,_that.pix);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String invoiceId,  int number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown)  InvoiceStatus status, @JsonKey(unknownEnumValue: ChargeKind.period)  ChargeKind kind,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime createdAt,  DateTime expiresAt,  DateTime? paidAt,  DateTime? periodStart,  DateTime? periodEnd,  PixData? pix)?  $default,) {final _that = this;
switch (_that) {
case _Invoice() when $default != null:
return $default(_that.invoiceId,_that.number,_that.status,_that.kind,_that.planCode,_that.cycle,_that.amount,_that.createdAt,_that.expiresAt,_that.paidAt,_that.periodStart,_that.periodEnd,_that.pix);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Invoice implements Invoice {
  const _Invoice({required this.invoiceId, required this.number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown) required this.status, @JsonKey(unknownEnumValue: ChargeKind.period) this.kind = ChargeKind.period, required this.planCode, required this.cycle, @MoneyJsonConverter() required this.amount, required this.createdAt, required this.expiresAt, this.paidAt, this.periodStart, this.periodEnd, this.pix});
  factory _Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);

@override final  String invoiceId;
@override final  int number;
@override@JsonKey(unknownEnumValue: InvoiceStatus.unknown) final  InvoiceStatus status;
@override@JsonKey(unknownEnumValue: ChargeKind.period) final  ChargeKind kind;
@override final  String planCode;
@override final  BillingCycle cycle;
@override@MoneyJsonConverter() final  Money amount;
@override final  DateTime createdAt;
@override final  DateTime expiresAt;
@override final  DateTime? paidAt;
@override final  DateTime? periodStart;
@override final  DateTime? periodEnd;
@override final  PixData? pix;

/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceCopyWith<_Invoice> get copyWith => __$InvoiceCopyWithImpl<_Invoice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Invoice&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.pix, pix) || other.pix == pix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoiceId,number,status,kind,planCode,cycle,amount,createdAt,expiresAt,paidAt,periodStart,periodEnd,pix);

@override
String toString() {
  return 'Invoice(invoiceId: $invoiceId, number: $number, status: $status, kind: $kind, planCode: $planCode, cycle: $cycle, amount: $amount, createdAt: $createdAt, expiresAt: $expiresAt, paidAt: $paidAt, periodStart: $periodStart, periodEnd: $periodEnd, pix: $pix)';
}


}

/// @nodoc
abstract mixin class _$InvoiceCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$InvoiceCopyWith(_Invoice value, $Res Function(_Invoice) _then) = __$InvoiceCopyWithImpl;
@override @useResult
$Res call({
 String invoiceId, int number,@JsonKey(unknownEnumValue: InvoiceStatus.unknown) InvoiceStatus status,@JsonKey(unknownEnumValue: ChargeKind.period) ChargeKind kind, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime createdAt, DateTime expiresAt, DateTime? paidAt, DateTime? periodStart, DateTime? periodEnd, PixData? pix
});


@override $PixDataCopyWith<$Res>? get pix;

}
/// @nodoc
class __$InvoiceCopyWithImpl<$Res>
    implements _$InvoiceCopyWith<$Res> {
  __$InvoiceCopyWithImpl(this._self, this._then);

  final _Invoice _self;
  final $Res Function(_Invoice) _then;

/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invoiceId = null,Object? number = null,Object? status = null,Object? kind = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? createdAt = null,Object? expiresAt = null,Object? paidAt = freezed,Object? periodStart = freezed,Object? periodEnd = freezed,Object? pix = freezed,}) {
  return _then(_Invoice(
invoiceId: null == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceStatus,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ChargeKind,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,periodEnd: freezed == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,pix: freezed == pix ? _self.pix : pix // ignore: cast_nullable_to_non_nullable
as PixData?,
  ));
}

/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PixDataCopyWith<$Res>? get pix {
    if (_self.pix == null) {
    return null;
  }

  return $PixDataCopyWith<$Res>(_self.pix!, (value) {
    return _then(_self.copyWith(pix: value));
  });
}
}


/// @nodoc
mixin _$BillingProfile {

 String? get legalName; String? get documentType; String? get document; String? get email; String? get postalCode; String? get street; String? get streetNumber; String? get complement; String? get district; String? get city; String? get state; int get version; DateTime? get updatedAt;
/// Create a copy of BillingProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillingProfileCopyWith<BillingProfile> get copyWith => _$BillingProfileCopyWithImpl<BillingProfile>(this as BillingProfile, _$identity);

  /// Serializes this BillingProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillingProfile&&(identical(other.legalName, legalName) || other.legalName == legalName)&&(identical(other.documentType, documentType) || other.documentType == documentType)&&(identical(other.document, document) || other.document == document)&&(identical(other.email, email) || other.email == email)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.street, street) || other.street == street)&&(identical(other.streetNumber, streetNumber) || other.streetNumber == streetNumber)&&(identical(other.complement, complement) || other.complement == complement)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.version, version) || other.version == version)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,legalName,documentType,document,email,postalCode,street,streetNumber,complement,district,city,state,version,updatedAt);

@override
String toString() {
  return 'BillingProfile(legalName: $legalName, documentType: $documentType, document: $document, email: $email, postalCode: $postalCode, street: $street, streetNumber: $streetNumber, complement: $complement, district: $district, city: $city, state: $state, version: $version, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $BillingProfileCopyWith<$Res>  {
  factory $BillingProfileCopyWith(BillingProfile value, $Res Function(BillingProfile) _then) = _$BillingProfileCopyWithImpl;
@useResult
$Res call({
 String? legalName, String? documentType, String? document, String? email, String? postalCode, String? street, String? streetNumber, String? complement, String? district, String? city, String? state, int version, DateTime? updatedAt
});




}
/// @nodoc
class _$BillingProfileCopyWithImpl<$Res>
    implements $BillingProfileCopyWith<$Res> {
  _$BillingProfileCopyWithImpl(this._self, this._then);

  final BillingProfile _self;
  final $Res Function(BillingProfile) _then;

/// Create a copy of BillingProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? legalName = freezed,Object? documentType = freezed,Object? document = freezed,Object? email = freezed,Object? postalCode = freezed,Object? street = freezed,Object? streetNumber = freezed,Object? complement = freezed,Object? district = freezed,Object? city = freezed,Object? state = freezed,Object? version = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
legalName: freezed == legalName ? _self.legalName : legalName // ignore: cast_nullable_to_non_nullable
as String?,documentType: freezed == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,streetNumber: freezed == streetNumber ? _self.streetNumber : streetNumber // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BillingProfile].
extension BillingProfilePatterns on BillingProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillingProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillingProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillingProfile value)  $default,){
final _that = this;
switch (_that) {
case _BillingProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillingProfile value)?  $default,){
final _that = this;
switch (_that) {
case _BillingProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? legalName,  String? documentType,  String? document,  String? email,  String? postalCode,  String? street,  String? streetNumber,  String? complement,  String? district,  String? city,  String? state,  int version,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillingProfile() when $default != null:
return $default(_that.legalName,_that.documentType,_that.document,_that.email,_that.postalCode,_that.street,_that.streetNumber,_that.complement,_that.district,_that.city,_that.state,_that.version,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? legalName,  String? documentType,  String? document,  String? email,  String? postalCode,  String? street,  String? streetNumber,  String? complement,  String? district,  String? city,  String? state,  int version,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _BillingProfile():
return $default(_that.legalName,_that.documentType,_that.document,_that.email,_that.postalCode,_that.street,_that.streetNumber,_that.complement,_that.district,_that.city,_that.state,_that.version,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? legalName,  String? documentType,  String? document,  String? email,  String? postalCode,  String? street,  String? streetNumber,  String? complement,  String? district,  String? city,  String? state,  int version,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _BillingProfile() when $default != null:
return $default(_that.legalName,_that.documentType,_that.document,_that.email,_that.postalCode,_that.street,_that.streetNumber,_that.complement,_that.district,_that.city,_that.state,_that.version,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BillingProfile extends BillingProfile {
  const _BillingProfile({this.legalName, this.documentType, this.document, this.email, this.postalCode, this.street, this.streetNumber, this.complement, this.district, this.city, this.state, this.version = 0, this.updatedAt}): super._();
  factory _BillingProfile.fromJson(Map<String, dynamic> json) => _$BillingProfileFromJson(json);

@override final  String? legalName;
@override final  String? documentType;
@override final  String? document;
@override final  String? email;
@override final  String? postalCode;
@override final  String? street;
@override final  String? streetNumber;
@override final  String? complement;
@override final  String? district;
@override final  String? city;
@override final  String? state;
@override@JsonKey() final  int version;
@override final  DateTime? updatedAt;

/// Create a copy of BillingProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillingProfileCopyWith<_BillingProfile> get copyWith => __$BillingProfileCopyWithImpl<_BillingProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillingProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillingProfile&&(identical(other.legalName, legalName) || other.legalName == legalName)&&(identical(other.documentType, documentType) || other.documentType == documentType)&&(identical(other.document, document) || other.document == document)&&(identical(other.email, email) || other.email == email)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.street, street) || other.street == street)&&(identical(other.streetNumber, streetNumber) || other.streetNumber == streetNumber)&&(identical(other.complement, complement) || other.complement == complement)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.version, version) || other.version == version)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,legalName,documentType,document,email,postalCode,street,streetNumber,complement,district,city,state,version,updatedAt);

@override
String toString() {
  return 'BillingProfile(legalName: $legalName, documentType: $documentType, document: $document, email: $email, postalCode: $postalCode, street: $street, streetNumber: $streetNumber, complement: $complement, district: $district, city: $city, state: $state, version: $version, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$BillingProfileCopyWith<$Res> implements $BillingProfileCopyWith<$Res> {
  factory _$BillingProfileCopyWith(_BillingProfile value, $Res Function(_BillingProfile) _then) = __$BillingProfileCopyWithImpl;
@override @useResult
$Res call({
 String? legalName, String? documentType, String? document, String? email, String? postalCode, String? street, String? streetNumber, String? complement, String? district, String? city, String? state, int version, DateTime? updatedAt
});




}
/// @nodoc
class __$BillingProfileCopyWithImpl<$Res>
    implements _$BillingProfileCopyWith<$Res> {
  __$BillingProfileCopyWithImpl(this._self, this._then);

  final _BillingProfile _self;
  final $Res Function(_BillingProfile) _then;

/// Create a copy of BillingProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? legalName = freezed,Object? documentType = freezed,Object? document = freezed,Object? email = freezed,Object? postalCode = freezed,Object? street = freezed,Object? streetNumber = freezed,Object? complement = freezed,Object? district = freezed,Object? city = freezed,Object? state = freezed,Object? version = null,Object? updatedAt = freezed,}) {
  return _then(_BillingProfile(
legalName: freezed == legalName ? _self.legalName : legalName // ignore: cast_nullable_to_non_nullable
as String?,documentType: freezed == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,streetNumber: freezed == streetNumber ? _self.streetNumber : streetNumber // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
