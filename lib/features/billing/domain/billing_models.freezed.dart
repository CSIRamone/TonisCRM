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
mixin _$Quote {

 String get quoteId; String get planCode; BillingCycle get cycle;@MoneyJsonConverter() Money get amount; DateTime get expiresAt;
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteCopyWith<Quote> get copyWith => _$QuoteCopyWithImpl<Quote>(this as Quote, _$identity);

  /// Serializes this Quote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quote&&(identical(other.quoteId, quoteId) || other.quoteId == quoteId)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quoteId,planCode,cycle,amount,expiresAt);

@override
String toString() {
  return 'Quote(quoteId: $quoteId, planCode: $planCode, cycle: $cycle, amount: $amount, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $QuoteCopyWith<$Res>  {
  factory $QuoteCopyWith(Quote value, $Res Function(Quote) _then) = _$QuoteCopyWithImpl;
@useResult
$Res call({
 String quoteId, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime expiresAt
});




}
/// @nodoc
class _$QuoteCopyWithImpl<$Res>
    implements $QuoteCopyWith<$Res> {
  _$QuoteCopyWithImpl(this._self, this._then);

  final Quote _self;
  final $Res Function(Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quoteId = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
quoteId: null == quoteId ? _self.quoteId : quoteId // ignore: cast_nullable_to_non_nullable
as String,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String quoteId,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.quoteId,_that.planCode,_that.cycle,_that.amount,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String quoteId,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _Quote():
return $default(_that.quoteId,_that.planCode,_that.cycle,_that.amount,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String quoteId,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.quoteId,_that.planCode,_that.cycle,_that.amount,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Quote implements Quote {
  const _Quote({required this.quoteId, required this.planCode, required this.cycle, @MoneyJsonConverter() required this.amount, required this.expiresAt});
  factory _Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);

@override final  String quoteId;
@override final  String planCode;
@override final  BillingCycle cycle;
@override@MoneyJsonConverter() final  Money amount;
@override final  DateTime expiresAt;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quote&&(identical(other.quoteId, quoteId) || other.quoteId == quoteId)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quoteId,planCode,cycle,amount,expiresAt);

@override
String toString() {
  return 'Quote(quoteId: $quoteId, planCode: $planCode, cycle: $cycle, amount: $amount, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$QuoteCopyWith<$Res> implements $QuoteCopyWith<$Res> {
  factory _$QuoteCopyWith(_Quote value, $Res Function(_Quote) _then) = __$QuoteCopyWithImpl;
@override @useResult
$Res call({
 String quoteId, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime expiresAt
});




}
/// @nodoc
class __$QuoteCopyWithImpl<$Res>
    implements _$QuoteCopyWith<$Res> {
  __$QuoteCopyWithImpl(this._self, this._then);

  final _Quote _self;
  final $Res Function(_Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quoteId = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? expiresAt = null,}) {
  return _then(_Quote(
quoteId: null == quoteId ? _self.quoteId : quoteId // ignore: cast_nullable_to_non_nullable
as String,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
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

 String get invoiceId; int get number;@JsonKey(unknownEnumValue: InvoiceStatus.unknown) InvoiceStatus get status; String get planCode; BillingCycle get cycle;@MoneyJsonConverter() Money get amount; DateTime get createdAt; DateTime get expiresAt; DateTime? get paidAt; DateTime? get periodStart; DateTime? get periodEnd; PixData? get pix;
/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceCopyWith<Invoice> get copyWith => _$InvoiceCopyWithImpl<Invoice>(this as Invoice, _$identity);

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Invoice&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.pix, pix) || other.pix == pix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoiceId,number,status,planCode,cycle,amount,createdAt,expiresAt,paidAt,periodStart,periodEnd,pix);

@override
String toString() {
  return 'Invoice(invoiceId: $invoiceId, number: $number, status: $status, planCode: $planCode, cycle: $cycle, amount: $amount, createdAt: $createdAt, expiresAt: $expiresAt, paidAt: $paidAt, periodStart: $periodStart, periodEnd: $periodEnd, pix: $pix)';
}


}

/// @nodoc
abstract mixin class $InvoiceCopyWith<$Res>  {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) _then) = _$InvoiceCopyWithImpl;
@useResult
$Res call({
 String invoiceId, int number,@JsonKey(unknownEnumValue: InvoiceStatus.unknown) InvoiceStatus status, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime createdAt, DateTime expiresAt, DateTime? paidAt, DateTime? periodStart, DateTime? periodEnd, PixData? pix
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
@pragma('vm:prefer-inline') @override $Res call({Object? invoiceId = null,Object? number = null,Object? status = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? createdAt = null,Object? expiresAt = null,Object? paidAt = freezed,Object? periodStart = freezed,Object? periodEnd = freezed,Object? pix = freezed,}) {
  return _then(_self.copyWith(
invoiceId: null == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceStatus,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String invoiceId,  int number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown)  InvoiceStatus status,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime createdAt,  DateTime expiresAt,  DateTime? paidAt,  DateTime? periodStart,  DateTime? periodEnd,  PixData? pix)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Invoice() when $default != null:
return $default(_that.invoiceId,_that.number,_that.status,_that.planCode,_that.cycle,_that.amount,_that.createdAt,_that.expiresAt,_that.paidAt,_that.periodStart,_that.periodEnd,_that.pix);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String invoiceId,  int number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown)  InvoiceStatus status,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime createdAt,  DateTime expiresAt,  DateTime? paidAt,  DateTime? periodStart,  DateTime? periodEnd,  PixData? pix)  $default,) {final _that = this;
switch (_that) {
case _Invoice():
return $default(_that.invoiceId,_that.number,_that.status,_that.planCode,_that.cycle,_that.amount,_that.createdAt,_that.expiresAt,_that.paidAt,_that.periodStart,_that.periodEnd,_that.pix);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String invoiceId,  int number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown)  InvoiceStatus status,  String planCode,  BillingCycle cycle, @MoneyJsonConverter()  Money amount,  DateTime createdAt,  DateTime expiresAt,  DateTime? paidAt,  DateTime? periodStart,  DateTime? periodEnd,  PixData? pix)?  $default,) {final _that = this;
switch (_that) {
case _Invoice() when $default != null:
return $default(_that.invoiceId,_that.number,_that.status,_that.planCode,_that.cycle,_that.amount,_that.createdAt,_that.expiresAt,_that.paidAt,_that.periodStart,_that.periodEnd,_that.pix);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Invoice implements Invoice {
  const _Invoice({required this.invoiceId, required this.number, @JsonKey(unknownEnumValue: InvoiceStatus.unknown) required this.status, required this.planCode, required this.cycle, @MoneyJsonConverter() required this.amount, required this.createdAt, required this.expiresAt, this.paidAt, this.periodStart, this.periodEnd, this.pix});
  factory _Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);

@override final  String invoiceId;
@override final  int number;
@override@JsonKey(unknownEnumValue: InvoiceStatus.unknown) final  InvoiceStatus status;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Invoice&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.pix, pix) || other.pix == pix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,invoiceId,number,status,planCode,cycle,amount,createdAt,expiresAt,paidAt,periodStart,periodEnd,pix);

@override
String toString() {
  return 'Invoice(invoiceId: $invoiceId, number: $number, status: $status, planCode: $planCode, cycle: $cycle, amount: $amount, createdAt: $createdAt, expiresAt: $expiresAt, paidAt: $paidAt, periodStart: $periodStart, periodEnd: $periodEnd, pix: $pix)';
}


}

/// @nodoc
abstract mixin class _$InvoiceCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$InvoiceCopyWith(_Invoice value, $Res Function(_Invoice) _then) = __$InvoiceCopyWithImpl;
@override @useResult
$Res call({
 String invoiceId, int number,@JsonKey(unknownEnumValue: InvoiceStatus.unknown) InvoiceStatus status, String planCode, BillingCycle cycle,@MoneyJsonConverter() Money amount, DateTime createdAt, DateTime expiresAt, DateTime? paidAt, DateTime? periodStart, DateTime? periodEnd, PixData? pix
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
@override @pragma('vm:prefer-inline') $Res call({Object? invoiceId = null,Object? number = null,Object? status = null,Object? planCode = null,Object? cycle = null,Object? amount = null,Object? createdAt = null,Object? expiresAt = null,Object? paidAt = freezed,Object? periodStart = freezed,Object? periodEnd = freezed,Object? pix = freezed,}) {
  return _then(_Invoice(
invoiceId: null == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InvoiceStatus,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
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

// dart format on
