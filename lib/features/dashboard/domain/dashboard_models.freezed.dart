// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SalesTotal {

 int get count;@MoneyJsonConverter() Money get amount;
/// Create a copy of SalesTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesTotalCopyWith<SalesTotal> get copyWith => _$SalesTotalCopyWithImpl<SalesTotal>(this as SalesTotal, _$identity);

  /// Serializes this SalesTotal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesTotal&&(identical(other.count, count) || other.count == count)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,amount);

@override
String toString() {
  return 'SalesTotal(count: $count, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $SalesTotalCopyWith<$Res>  {
  factory $SalesTotalCopyWith(SalesTotal value, $Res Function(SalesTotal) _then) = _$SalesTotalCopyWithImpl;
@useResult
$Res call({
 int count,@MoneyJsonConverter() Money amount
});




}
/// @nodoc
class _$SalesTotalCopyWithImpl<$Res>
    implements $SalesTotalCopyWith<$Res> {
  _$SalesTotalCopyWithImpl(this._self, this._then);

  final SalesTotal _self;
  final $Res Function(SalesTotal) _then;

/// Create a copy of SalesTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? amount = null,}) {
  return _then(_self.copyWith(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesTotal].
extension SalesTotalPatterns on SalesTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesTotal value)  $default,){
final _that = this;
switch (_that) {
case _SalesTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesTotal value)?  $default,){
final _that = this;
switch (_that) {
case _SalesTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count, @MoneyJsonConverter()  Money amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesTotal() when $default != null:
return $default(_that.count,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count, @MoneyJsonConverter()  Money amount)  $default,) {final _that = this;
switch (_that) {
case _SalesTotal():
return $default(_that.count,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count, @MoneyJsonConverter()  Money amount)?  $default,) {final _that = this;
switch (_that) {
case _SalesTotal() when $default != null:
return $default(_that.count,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SalesTotal implements SalesTotal {
  const _SalesTotal({required this.count, @MoneyJsonConverter() required this.amount});
  factory _SalesTotal.fromJson(Map<String, dynamic> json) => _$SalesTotalFromJson(json);

@override final  int count;
@override@MoneyJsonConverter() final  Money amount;

/// Create a copy of SalesTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesTotalCopyWith<_SalesTotal> get copyWith => __$SalesTotalCopyWithImpl<_SalesTotal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalesTotalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesTotal&&(identical(other.count, count) || other.count == count)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,amount);

@override
String toString() {
  return 'SalesTotal(count: $count, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$SalesTotalCopyWith<$Res> implements $SalesTotalCopyWith<$Res> {
  factory _$SalesTotalCopyWith(_SalesTotal value, $Res Function(_SalesTotal) _then) = __$SalesTotalCopyWithImpl;
@override @useResult
$Res call({
 int count,@MoneyJsonConverter() Money amount
});




}
/// @nodoc
class __$SalesTotalCopyWithImpl<$Res>
    implements _$SalesTotalCopyWith<$Res> {
  __$SalesTotalCopyWithImpl(this._self, this._then);

  final _SalesTotal _self;
  final $Res Function(_SalesTotal) _then;

/// Create a copy of SalesTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? amount = null,}) {
  return _then(_SalesTotal(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}


/// @nodoc
mixin _$ClosedOpportunities {

 int get wonCount;@MoneyJsonConverter() Money get wonEstimated; int get lostCount;@MoneyJsonConverter() Money get lostEstimated;
/// Create a copy of ClosedOpportunities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClosedOpportunitiesCopyWith<ClosedOpportunities> get copyWith => _$ClosedOpportunitiesCopyWithImpl<ClosedOpportunities>(this as ClosedOpportunities, _$identity);

  /// Serializes this ClosedOpportunities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClosedOpportunities&&(identical(other.wonCount, wonCount) || other.wonCount == wonCount)&&(identical(other.wonEstimated, wonEstimated) || other.wonEstimated == wonEstimated)&&(identical(other.lostCount, lostCount) || other.lostCount == lostCount)&&(identical(other.lostEstimated, lostEstimated) || other.lostEstimated == lostEstimated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wonCount,wonEstimated,lostCount,lostEstimated);

@override
String toString() {
  return 'ClosedOpportunities(wonCount: $wonCount, wonEstimated: $wonEstimated, lostCount: $lostCount, lostEstimated: $lostEstimated)';
}


}

/// @nodoc
abstract mixin class $ClosedOpportunitiesCopyWith<$Res>  {
  factory $ClosedOpportunitiesCopyWith(ClosedOpportunities value, $Res Function(ClosedOpportunities) _then) = _$ClosedOpportunitiesCopyWithImpl;
@useResult
$Res call({
 int wonCount,@MoneyJsonConverter() Money wonEstimated, int lostCount,@MoneyJsonConverter() Money lostEstimated
});




}
/// @nodoc
class _$ClosedOpportunitiesCopyWithImpl<$Res>
    implements $ClosedOpportunitiesCopyWith<$Res> {
  _$ClosedOpportunitiesCopyWithImpl(this._self, this._then);

  final ClosedOpportunities _self;
  final $Res Function(ClosedOpportunities) _then;

/// Create a copy of ClosedOpportunities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wonCount = null,Object? wonEstimated = null,Object? lostCount = null,Object? lostEstimated = null,}) {
  return _then(_self.copyWith(
wonCount: null == wonCount ? _self.wonCount : wonCount // ignore: cast_nullable_to_non_nullable
as int,wonEstimated: null == wonEstimated ? _self.wonEstimated : wonEstimated // ignore: cast_nullable_to_non_nullable
as Money,lostCount: null == lostCount ? _self.lostCount : lostCount // ignore: cast_nullable_to_non_nullable
as int,lostEstimated: null == lostEstimated ? _self.lostEstimated : lostEstimated // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [ClosedOpportunities].
extension ClosedOpportunitiesPatterns on ClosedOpportunities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClosedOpportunities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClosedOpportunities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClosedOpportunities value)  $default,){
final _that = this;
switch (_that) {
case _ClosedOpportunities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClosedOpportunities value)?  $default,){
final _that = this;
switch (_that) {
case _ClosedOpportunities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wonCount, @MoneyJsonConverter()  Money wonEstimated,  int lostCount, @MoneyJsonConverter()  Money lostEstimated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClosedOpportunities() when $default != null:
return $default(_that.wonCount,_that.wonEstimated,_that.lostCount,_that.lostEstimated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wonCount, @MoneyJsonConverter()  Money wonEstimated,  int lostCount, @MoneyJsonConverter()  Money lostEstimated)  $default,) {final _that = this;
switch (_that) {
case _ClosedOpportunities():
return $default(_that.wonCount,_that.wonEstimated,_that.lostCount,_that.lostEstimated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wonCount, @MoneyJsonConverter()  Money wonEstimated,  int lostCount, @MoneyJsonConverter()  Money lostEstimated)?  $default,) {final _that = this;
switch (_that) {
case _ClosedOpportunities() when $default != null:
return $default(_that.wonCount,_that.wonEstimated,_that.lostCount,_that.lostEstimated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClosedOpportunities implements ClosedOpportunities {
  const _ClosedOpportunities({required this.wonCount, @MoneyJsonConverter() required this.wonEstimated, required this.lostCount, @MoneyJsonConverter() required this.lostEstimated});
  factory _ClosedOpportunities.fromJson(Map<String, dynamic> json) => _$ClosedOpportunitiesFromJson(json);

@override final  int wonCount;
@override@MoneyJsonConverter() final  Money wonEstimated;
@override final  int lostCount;
@override@MoneyJsonConverter() final  Money lostEstimated;

/// Create a copy of ClosedOpportunities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClosedOpportunitiesCopyWith<_ClosedOpportunities> get copyWith => __$ClosedOpportunitiesCopyWithImpl<_ClosedOpportunities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClosedOpportunitiesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClosedOpportunities&&(identical(other.wonCount, wonCount) || other.wonCount == wonCount)&&(identical(other.wonEstimated, wonEstimated) || other.wonEstimated == wonEstimated)&&(identical(other.lostCount, lostCount) || other.lostCount == lostCount)&&(identical(other.lostEstimated, lostEstimated) || other.lostEstimated == lostEstimated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wonCount,wonEstimated,lostCount,lostEstimated);

@override
String toString() {
  return 'ClosedOpportunities(wonCount: $wonCount, wonEstimated: $wonEstimated, lostCount: $lostCount, lostEstimated: $lostEstimated)';
}


}

/// @nodoc
abstract mixin class _$ClosedOpportunitiesCopyWith<$Res> implements $ClosedOpportunitiesCopyWith<$Res> {
  factory _$ClosedOpportunitiesCopyWith(_ClosedOpportunities value, $Res Function(_ClosedOpportunities) _then) = __$ClosedOpportunitiesCopyWithImpl;
@override @useResult
$Res call({
 int wonCount,@MoneyJsonConverter() Money wonEstimated, int lostCount,@MoneyJsonConverter() Money lostEstimated
});




}
/// @nodoc
class __$ClosedOpportunitiesCopyWithImpl<$Res>
    implements _$ClosedOpportunitiesCopyWith<$Res> {
  __$ClosedOpportunitiesCopyWithImpl(this._self, this._then);

  final _ClosedOpportunities _self;
  final $Res Function(_ClosedOpportunities) _then;

/// Create a copy of ClosedOpportunities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wonCount = null,Object? wonEstimated = null,Object? lostCount = null,Object? lostEstimated = null,}) {
  return _then(_ClosedOpportunities(
wonCount: null == wonCount ? _self.wonCount : wonCount // ignore: cast_nullable_to_non_nullable
as int,wonEstimated: null == wonEstimated ? _self.wonEstimated : wonEstimated // ignore: cast_nullable_to_non_nullable
as Money,lostCount: null == lostCount ? _self.lostCount : lostCount // ignore: cast_nullable_to_non_nullable
as int,lostEstimated: null == lostEstimated ? _self.lostEstimated : lostEstimated // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}


/// @nodoc
mixin _$StageLoad {

 String get stageId; String get name; int get count;@MoneyJsonConverter() Money get estimated;
/// Create a copy of StageLoad
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StageLoadCopyWith<StageLoad> get copyWith => _$StageLoadCopyWithImpl<StageLoad>(this as StageLoad, _$identity);

  /// Serializes this StageLoad to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageLoad&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.estimated, estimated) || other.estimated == estimated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stageId,name,count,estimated);

@override
String toString() {
  return 'StageLoad(stageId: $stageId, name: $name, count: $count, estimated: $estimated)';
}


}

/// @nodoc
abstract mixin class $StageLoadCopyWith<$Res>  {
  factory $StageLoadCopyWith(StageLoad value, $Res Function(StageLoad) _then) = _$StageLoadCopyWithImpl;
@useResult
$Res call({
 String stageId, String name, int count,@MoneyJsonConverter() Money estimated
});




}
/// @nodoc
class _$StageLoadCopyWithImpl<$Res>
    implements $StageLoadCopyWith<$Res> {
  _$StageLoadCopyWithImpl(this._self, this._then);

  final StageLoad _self;
  final $Res Function(StageLoad) _then;

/// Create a copy of StageLoad
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stageId = null,Object? name = null,Object? count = null,Object? estimated = null,}) {
  return _then(_self.copyWith(
stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,estimated: null == estimated ? _self.estimated : estimated // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [StageLoad].
extension StageLoadPatterns on StageLoad {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StageLoad value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StageLoad() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StageLoad value)  $default,){
final _that = this;
switch (_that) {
case _StageLoad():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StageLoad value)?  $default,){
final _that = this;
switch (_that) {
case _StageLoad() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stageId,  String name,  int count, @MoneyJsonConverter()  Money estimated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StageLoad() when $default != null:
return $default(_that.stageId,_that.name,_that.count,_that.estimated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stageId,  String name,  int count, @MoneyJsonConverter()  Money estimated)  $default,) {final _that = this;
switch (_that) {
case _StageLoad():
return $default(_that.stageId,_that.name,_that.count,_that.estimated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stageId,  String name,  int count, @MoneyJsonConverter()  Money estimated)?  $default,) {final _that = this;
switch (_that) {
case _StageLoad() when $default != null:
return $default(_that.stageId,_that.name,_that.count,_that.estimated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StageLoad implements StageLoad {
  const _StageLoad({required this.stageId, required this.name, required this.count, @MoneyJsonConverter() required this.estimated});
  factory _StageLoad.fromJson(Map<String, dynamic> json) => _$StageLoadFromJson(json);

@override final  String stageId;
@override final  String name;
@override final  int count;
@override@MoneyJsonConverter() final  Money estimated;

/// Create a copy of StageLoad
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StageLoadCopyWith<_StageLoad> get copyWith => __$StageLoadCopyWithImpl<_StageLoad>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StageLoadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StageLoad&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.estimated, estimated) || other.estimated == estimated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stageId,name,count,estimated);

@override
String toString() {
  return 'StageLoad(stageId: $stageId, name: $name, count: $count, estimated: $estimated)';
}


}

/// @nodoc
abstract mixin class _$StageLoadCopyWith<$Res> implements $StageLoadCopyWith<$Res> {
  factory _$StageLoadCopyWith(_StageLoad value, $Res Function(_StageLoad) _then) = __$StageLoadCopyWithImpl;
@override @useResult
$Res call({
 String stageId, String name, int count,@MoneyJsonConverter() Money estimated
});




}
/// @nodoc
class __$StageLoadCopyWithImpl<$Res>
    implements _$StageLoadCopyWith<$Res> {
  __$StageLoadCopyWithImpl(this._self, this._then);

  final _StageLoad _self;
  final $Res Function(_StageLoad) _then;

/// Create a copy of StageLoad
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stageId = null,Object? name = null,Object? count = null,Object? estimated = null,}) {
  return _then(_StageLoad(
stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,estimated: null == estimated ? _self.estimated : estimated // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}


/// @nodoc
mixin _$CommissionTotals {

@MoneyJsonConverter() Money get pending;@MoneyJsonConverter() Money get approved;
/// Create a copy of CommissionTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommissionTotalsCopyWith<CommissionTotals> get copyWith => _$CommissionTotalsCopyWithImpl<CommissionTotals>(this as CommissionTotals, _$identity);

  /// Serializes this CommissionTotals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommissionTotals&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.approved, approved) || other.approved == approved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pending,approved);

@override
String toString() {
  return 'CommissionTotals(pending: $pending, approved: $approved)';
}


}

/// @nodoc
abstract mixin class $CommissionTotalsCopyWith<$Res>  {
  factory $CommissionTotalsCopyWith(CommissionTotals value, $Res Function(CommissionTotals) _then) = _$CommissionTotalsCopyWithImpl;
@useResult
$Res call({
@MoneyJsonConverter() Money pending,@MoneyJsonConverter() Money approved
});




}
/// @nodoc
class _$CommissionTotalsCopyWithImpl<$Res>
    implements $CommissionTotalsCopyWith<$Res> {
  _$CommissionTotalsCopyWithImpl(this._self, this._then);

  final CommissionTotals _self;
  final $Res Function(CommissionTotals) _then;

/// Create a copy of CommissionTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pending = null,Object? approved = null,}) {
  return _then(_self.copyWith(
pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Money,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

}


/// Adds pattern-matching-related methods to [CommissionTotals].
extension CommissionTotalsPatterns on CommissionTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommissionTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommissionTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommissionTotals value)  $default,){
final _that = this;
switch (_that) {
case _CommissionTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommissionTotals value)?  $default,){
final _that = this;
switch (_that) {
case _CommissionTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@MoneyJsonConverter()  Money pending, @MoneyJsonConverter()  Money approved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommissionTotals() when $default != null:
return $default(_that.pending,_that.approved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@MoneyJsonConverter()  Money pending, @MoneyJsonConverter()  Money approved)  $default,) {final _that = this;
switch (_that) {
case _CommissionTotals():
return $default(_that.pending,_that.approved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@MoneyJsonConverter()  Money pending, @MoneyJsonConverter()  Money approved)?  $default,) {final _that = this;
switch (_that) {
case _CommissionTotals() when $default != null:
return $default(_that.pending,_that.approved);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommissionTotals implements CommissionTotals {
  const _CommissionTotals({@MoneyJsonConverter() required this.pending, @MoneyJsonConverter() required this.approved});
  factory _CommissionTotals.fromJson(Map<String, dynamic> json) => _$CommissionTotalsFromJson(json);

@override@MoneyJsonConverter() final  Money pending;
@override@MoneyJsonConverter() final  Money approved;

/// Create a copy of CommissionTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommissionTotalsCopyWith<_CommissionTotals> get copyWith => __$CommissionTotalsCopyWithImpl<_CommissionTotals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommissionTotalsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommissionTotals&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.approved, approved) || other.approved == approved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pending,approved);

@override
String toString() {
  return 'CommissionTotals(pending: $pending, approved: $approved)';
}


}

/// @nodoc
abstract mixin class _$CommissionTotalsCopyWith<$Res> implements $CommissionTotalsCopyWith<$Res> {
  factory _$CommissionTotalsCopyWith(_CommissionTotals value, $Res Function(_CommissionTotals) _then) = __$CommissionTotalsCopyWithImpl;
@override @useResult
$Res call({
@MoneyJsonConverter() Money pending,@MoneyJsonConverter() Money approved
});




}
/// @nodoc
class __$CommissionTotalsCopyWithImpl<$Res>
    implements _$CommissionTotalsCopyWith<$Res> {
  __$CommissionTotalsCopyWithImpl(this._self, this._then);

  final _CommissionTotals _self;
  final $Res Function(_CommissionTotals) _then;

/// Create a copy of CommissionTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pending = null,Object? approved = null,}) {
  return _then(_CommissionTotals(
pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Money,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}


}


/// @nodoc
mixin _$GoalProgress {

@MoneyJsonConverter() Money? get target;@MoneyJsonConverter() Money get achieved; int? get percent;
/// Create a copy of GoalProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalProgressCopyWith<GoalProgress> get copyWith => _$GoalProgressCopyWithImpl<GoalProgress>(this as GoalProgress, _$identity);

  /// Serializes this GoalProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalProgress&&(identical(other.target, target) || other.target == target)&&(identical(other.achieved, achieved) || other.achieved == achieved)&&(identical(other.percent, percent) || other.percent == percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,target,achieved,percent);

@override
String toString() {
  return 'GoalProgress(target: $target, achieved: $achieved, percent: $percent)';
}


}

/// @nodoc
abstract mixin class $GoalProgressCopyWith<$Res>  {
  factory $GoalProgressCopyWith(GoalProgress value, $Res Function(GoalProgress) _then) = _$GoalProgressCopyWithImpl;
@useResult
$Res call({
@MoneyJsonConverter() Money? target,@MoneyJsonConverter() Money achieved, int? percent
});




}
/// @nodoc
class _$GoalProgressCopyWithImpl<$Res>
    implements $GoalProgressCopyWith<$Res> {
  _$GoalProgressCopyWithImpl(this._self, this._then);

  final GoalProgress _self;
  final $Res Function(GoalProgress) _then;

/// Create a copy of GoalProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? target = freezed,Object? achieved = null,Object? percent = freezed,}) {
  return _then(_self.copyWith(
target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Money?,achieved: null == achieved ? _self.achieved : achieved // ignore: cast_nullable_to_non_nullable
as Money,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalProgress].
extension GoalProgressPatterns on GoalProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalProgress value)  $default,){
final _that = this;
switch (_that) {
case _GoalProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalProgress value)?  $default,){
final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@MoneyJsonConverter()  Money? target, @MoneyJsonConverter()  Money achieved,  int? percent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
return $default(_that.target,_that.achieved,_that.percent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@MoneyJsonConverter()  Money? target, @MoneyJsonConverter()  Money achieved,  int? percent)  $default,) {final _that = this;
switch (_that) {
case _GoalProgress():
return $default(_that.target,_that.achieved,_that.percent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@MoneyJsonConverter()  Money? target, @MoneyJsonConverter()  Money achieved,  int? percent)?  $default,) {final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
return $default(_that.target,_that.achieved,_that.percent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoalProgress implements GoalProgress {
  const _GoalProgress({@MoneyJsonConverter() this.target, @MoneyJsonConverter() required this.achieved, this.percent});
  factory _GoalProgress.fromJson(Map<String, dynamic> json) => _$GoalProgressFromJson(json);

@override@MoneyJsonConverter() final  Money? target;
@override@MoneyJsonConverter() final  Money achieved;
@override final  int? percent;

/// Create a copy of GoalProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalProgressCopyWith<_GoalProgress> get copyWith => __$GoalProgressCopyWithImpl<_GoalProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalProgress&&(identical(other.target, target) || other.target == target)&&(identical(other.achieved, achieved) || other.achieved == achieved)&&(identical(other.percent, percent) || other.percent == percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,target,achieved,percent);

@override
String toString() {
  return 'GoalProgress(target: $target, achieved: $achieved, percent: $percent)';
}


}

/// @nodoc
abstract mixin class _$GoalProgressCopyWith<$Res> implements $GoalProgressCopyWith<$Res> {
  factory _$GoalProgressCopyWith(_GoalProgress value, $Res Function(_GoalProgress) _then) = __$GoalProgressCopyWithImpl;
@override @useResult
$Res call({
@MoneyJsonConverter() Money? target,@MoneyJsonConverter() Money achieved, int? percent
});




}
/// @nodoc
class __$GoalProgressCopyWithImpl<$Res>
    implements _$GoalProgressCopyWith<$Res> {
  __$GoalProgressCopyWithImpl(this._self, this._then);

  final _GoalProgress _self;
  final $Res Function(_GoalProgress) _then;

/// Create a copy of GoalProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? target = freezed,Object? achieved = null,Object? percent = freezed,}) {
  return _then(_GoalProgress(
target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Money?,achieved: null == achieved ? _self.achieved : achieved // ignore: cast_nullable_to_non_nullable
as Money,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$RankEntry {

 int get position; String get memberId; String get name; int get count;@MoneyJsonConverter() Money get amount;@MoneyJsonConverter() Money? get target; int? get percent;
/// Create a copy of RankEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankEntryCopyWith<RankEntry> get copyWith => _$RankEntryCopyWithImpl<RankEntry>(this as RankEntry, _$identity);

  /// Serializes this RankEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankEntry&&(identical(other.position, position) || other.position == position)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.target, target) || other.target == target)&&(identical(other.percent, percent) || other.percent == percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,position,memberId,name,count,amount,target,percent);

@override
String toString() {
  return 'RankEntry(position: $position, memberId: $memberId, name: $name, count: $count, amount: $amount, target: $target, percent: $percent)';
}


}

/// @nodoc
abstract mixin class $RankEntryCopyWith<$Res>  {
  factory $RankEntryCopyWith(RankEntry value, $Res Function(RankEntry) _then) = _$RankEntryCopyWithImpl;
@useResult
$Res call({
 int position, String memberId, String name, int count,@MoneyJsonConverter() Money amount,@MoneyJsonConverter() Money? target, int? percent
});




}
/// @nodoc
class _$RankEntryCopyWithImpl<$Res>
    implements $RankEntryCopyWith<$Res> {
  _$RankEntryCopyWithImpl(this._self, this._then);

  final RankEntry _self;
  final $Res Function(RankEntry) _then;

/// Create a copy of RankEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? memberId = null,Object? name = null,Object? count = null,Object? amount = null,Object? target = freezed,Object? percent = freezed,}) {
  return _then(_self.copyWith(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Money?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RankEntry].
extension RankEntryPatterns on RankEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankEntry value)  $default,){
final _that = this;
switch (_that) {
case _RankEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankEntry value)?  $default,){
final _that = this;
switch (_that) {
case _RankEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int position,  String memberId,  String name,  int count, @MoneyJsonConverter()  Money amount, @MoneyJsonConverter()  Money? target,  int? percent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankEntry() when $default != null:
return $default(_that.position,_that.memberId,_that.name,_that.count,_that.amount,_that.target,_that.percent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int position,  String memberId,  String name,  int count, @MoneyJsonConverter()  Money amount, @MoneyJsonConverter()  Money? target,  int? percent)  $default,) {final _that = this;
switch (_that) {
case _RankEntry():
return $default(_that.position,_that.memberId,_that.name,_that.count,_that.amount,_that.target,_that.percent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int position,  String memberId,  String name,  int count, @MoneyJsonConverter()  Money amount, @MoneyJsonConverter()  Money? target,  int? percent)?  $default,) {final _that = this;
switch (_that) {
case _RankEntry() when $default != null:
return $default(_that.position,_that.memberId,_that.name,_that.count,_that.amount,_that.target,_that.percent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RankEntry implements RankEntry {
  const _RankEntry({required this.position, required this.memberId, required this.name, required this.count, @MoneyJsonConverter() required this.amount, @MoneyJsonConverter() this.target, this.percent});
  factory _RankEntry.fromJson(Map<String, dynamic> json) => _$RankEntryFromJson(json);

@override final  int position;
@override final  String memberId;
@override final  String name;
@override final  int count;
@override@MoneyJsonConverter() final  Money amount;
@override@MoneyJsonConverter() final  Money? target;
@override final  int? percent;

/// Create a copy of RankEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankEntryCopyWith<_RankEntry> get copyWith => __$RankEntryCopyWithImpl<_RankEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RankEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankEntry&&(identical(other.position, position) || other.position == position)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.target, target) || other.target == target)&&(identical(other.percent, percent) || other.percent == percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,position,memberId,name,count,amount,target,percent);

@override
String toString() {
  return 'RankEntry(position: $position, memberId: $memberId, name: $name, count: $count, amount: $amount, target: $target, percent: $percent)';
}


}

/// @nodoc
abstract mixin class _$RankEntryCopyWith<$Res> implements $RankEntryCopyWith<$Res> {
  factory _$RankEntryCopyWith(_RankEntry value, $Res Function(_RankEntry) _then) = __$RankEntryCopyWithImpl;
@override @useResult
$Res call({
 int position, String memberId, String name, int count,@MoneyJsonConverter() Money amount,@MoneyJsonConverter() Money? target, int? percent
});




}
/// @nodoc
class __$RankEntryCopyWithImpl<$Res>
    implements _$RankEntryCopyWith<$Res> {
  __$RankEntryCopyWithImpl(this._self, this._then);

  final _RankEntry _self;
  final $Res Function(_RankEntry) _then;

/// Create a copy of RankEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? memberId = null,Object? name = null,Object? count = null,Object? amount = null,Object? target = freezed,Object? percent = freezed,}) {
  return _then(_RankEntry(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Money?,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$Dashboard {

 String get month;@JsonKey(unknownEnumValue: DashboardScope.self) DashboardScope get scope; SalesTotal get sales; SalesTotal get previousMonth; ClosedOpportunities get opportunitiesClosed; List<StageLoad> get openByStage; CommissionTotals get commission; bool get goalsEnabled; GoalProgress? get goal; List<RankEntry> get ranking;
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCopyWith<Dashboard> get copyWith => _$DashboardCopyWithImpl<Dashboard>(this as Dashboard, _$identity);

  /// Serializes this Dashboard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Dashboard&&(identical(other.month, month) || other.month == month)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.sales, sales) || other.sales == sales)&&(identical(other.previousMonth, previousMonth) || other.previousMonth == previousMonth)&&(identical(other.opportunitiesClosed, opportunitiesClosed) || other.opportunitiesClosed == opportunitiesClosed)&&const DeepCollectionEquality().equals(other.openByStage, openByStage)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.goalsEnabled, goalsEnabled) || other.goalsEnabled == goalsEnabled)&&(identical(other.goal, goal) || other.goal == goal)&&const DeepCollectionEquality().equals(other.ranking, ranking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,scope,sales,previousMonth,opportunitiesClosed,const DeepCollectionEquality().hash(openByStage),commission,goalsEnabled,goal,const DeepCollectionEquality().hash(ranking));

@override
String toString() {
  return 'Dashboard(month: $month, scope: $scope, sales: $sales, previousMonth: $previousMonth, opportunitiesClosed: $opportunitiesClosed, openByStage: $openByStage, commission: $commission, goalsEnabled: $goalsEnabled, goal: $goal, ranking: $ranking)';
}


}

/// @nodoc
abstract mixin class $DashboardCopyWith<$Res>  {
  factory $DashboardCopyWith(Dashboard value, $Res Function(Dashboard) _then) = _$DashboardCopyWithImpl;
@useResult
$Res call({
 String month,@JsonKey(unknownEnumValue: DashboardScope.self) DashboardScope scope, SalesTotal sales, SalesTotal previousMonth, ClosedOpportunities opportunitiesClosed, List<StageLoad> openByStage, CommissionTotals commission, bool goalsEnabled, GoalProgress? goal, List<RankEntry> ranking
});


$SalesTotalCopyWith<$Res> get sales;$SalesTotalCopyWith<$Res> get previousMonth;$ClosedOpportunitiesCopyWith<$Res> get opportunitiesClosed;$CommissionTotalsCopyWith<$Res> get commission;$GoalProgressCopyWith<$Res>? get goal;

}
/// @nodoc
class _$DashboardCopyWithImpl<$Res>
    implements $DashboardCopyWith<$Res> {
  _$DashboardCopyWithImpl(this._self, this._then);

  final Dashboard _self;
  final $Res Function(Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? scope = null,Object? sales = null,Object? previousMonth = null,Object? opportunitiesClosed = null,Object? openByStage = null,Object? commission = null,Object? goalsEnabled = null,Object? goal = freezed,Object? ranking = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as DashboardScope,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as SalesTotal,previousMonth: null == previousMonth ? _self.previousMonth : previousMonth // ignore: cast_nullable_to_non_nullable
as SalesTotal,opportunitiesClosed: null == opportunitiesClosed ? _self.opportunitiesClosed : opportunitiesClosed // ignore: cast_nullable_to_non_nullable
as ClosedOpportunities,openByStage: null == openByStage ? _self.openByStage : openByStage // ignore: cast_nullable_to_non_nullable
as List<StageLoad>,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as CommissionTotals,goalsEnabled: null == goalsEnabled ? _self.goalsEnabled : goalsEnabled // ignore: cast_nullable_to_non_nullable
as bool,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as GoalProgress?,ranking: null == ranking ? _self.ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<RankEntry>,
  ));
}
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesTotalCopyWith<$Res> get sales {
  
  return $SalesTotalCopyWith<$Res>(_self.sales, (value) {
    return _then(_self.copyWith(sales: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesTotalCopyWith<$Res> get previousMonth {
  
  return $SalesTotalCopyWith<$Res>(_self.previousMonth, (value) {
    return _then(_self.copyWith(previousMonth: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClosedOpportunitiesCopyWith<$Res> get opportunitiesClosed {
  
  return $ClosedOpportunitiesCopyWith<$Res>(_self.opportunitiesClosed, (value) {
    return _then(_self.copyWith(opportunitiesClosed: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommissionTotalsCopyWith<$Res> get commission {
  
  return $CommissionTotalsCopyWith<$Res>(_self.commission, (value) {
    return _then(_self.copyWith(commission: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalProgressCopyWith<$Res>? get goal {
    if (_self.goal == null) {
    return null;
  }

  return $GoalProgressCopyWith<$Res>(_self.goal!, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// Adds pattern-matching-related methods to [Dashboard].
extension DashboardPatterns on Dashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Dashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Dashboard value)  $default,){
final _that = this;
switch (_that) {
case _Dashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Dashboard value)?  $default,){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month, @JsonKey(unknownEnumValue: DashboardScope.self)  DashboardScope scope,  SalesTotal sales,  SalesTotal previousMonth,  ClosedOpportunities opportunitiesClosed,  List<StageLoad> openByStage,  CommissionTotals commission,  bool goalsEnabled,  GoalProgress? goal,  List<RankEntry> ranking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.month,_that.scope,_that.sales,_that.previousMonth,_that.opportunitiesClosed,_that.openByStage,_that.commission,_that.goalsEnabled,_that.goal,_that.ranking);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month, @JsonKey(unknownEnumValue: DashboardScope.self)  DashboardScope scope,  SalesTotal sales,  SalesTotal previousMonth,  ClosedOpportunities opportunitiesClosed,  List<StageLoad> openByStage,  CommissionTotals commission,  bool goalsEnabled,  GoalProgress? goal,  List<RankEntry> ranking)  $default,) {final _that = this;
switch (_that) {
case _Dashboard():
return $default(_that.month,_that.scope,_that.sales,_that.previousMonth,_that.opportunitiesClosed,_that.openByStage,_that.commission,_that.goalsEnabled,_that.goal,_that.ranking);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month, @JsonKey(unknownEnumValue: DashboardScope.self)  DashboardScope scope,  SalesTotal sales,  SalesTotal previousMonth,  ClosedOpportunities opportunitiesClosed,  List<StageLoad> openByStage,  CommissionTotals commission,  bool goalsEnabled,  GoalProgress? goal,  List<RankEntry> ranking)?  $default,) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.month,_that.scope,_that.sales,_that.previousMonth,_that.opportunitiesClosed,_that.openByStage,_that.commission,_that.goalsEnabled,_that.goal,_that.ranking);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Dashboard implements Dashboard {
  const _Dashboard({required this.month, @JsonKey(unknownEnumValue: DashboardScope.self) required this.scope, required this.sales, required this.previousMonth, required this.opportunitiesClosed, required final  List<StageLoad> openByStage, required this.commission, required this.goalsEnabled, this.goal, required final  List<RankEntry> ranking}): _openByStage = openByStage,_ranking = ranking;
  factory _Dashboard.fromJson(Map<String, dynamic> json) => _$DashboardFromJson(json);

@override final  String month;
@override@JsonKey(unknownEnumValue: DashboardScope.self) final  DashboardScope scope;
@override final  SalesTotal sales;
@override final  SalesTotal previousMonth;
@override final  ClosedOpportunities opportunitiesClosed;
 final  List<StageLoad> _openByStage;
@override List<StageLoad> get openByStage {
  if (_openByStage is EqualUnmodifiableListView) return _openByStage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_openByStage);
}

@override final  CommissionTotals commission;
@override final  bool goalsEnabled;
@override final  GoalProgress? goal;
 final  List<RankEntry> _ranking;
@override List<RankEntry> get ranking {
  if (_ranking is EqualUnmodifiableListView) return _ranking;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ranking);
}


/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCopyWith<_Dashboard> get copyWith => __$DashboardCopyWithImpl<_Dashboard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Dashboard&&(identical(other.month, month) || other.month == month)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.sales, sales) || other.sales == sales)&&(identical(other.previousMonth, previousMonth) || other.previousMonth == previousMonth)&&(identical(other.opportunitiesClosed, opportunitiesClosed) || other.opportunitiesClosed == opportunitiesClosed)&&const DeepCollectionEquality().equals(other._openByStage, _openByStage)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.goalsEnabled, goalsEnabled) || other.goalsEnabled == goalsEnabled)&&(identical(other.goal, goal) || other.goal == goal)&&const DeepCollectionEquality().equals(other._ranking, _ranking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,scope,sales,previousMonth,opportunitiesClosed,const DeepCollectionEquality().hash(_openByStage),commission,goalsEnabled,goal,const DeepCollectionEquality().hash(_ranking));

@override
String toString() {
  return 'Dashboard(month: $month, scope: $scope, sales: $sales, previousMonth: $previousMonth, opportunitiesClosed: $opportunitiesClosed, openByStage: $openByStage, commission: $commission, goalsEnabled: $goalsEnabled, goal: $goal, ranking: $ranking)';
}


}

/// @nodoc
abstract mixin class _$DashboardCopyWith<$Res> implements $DashboardCopyWith<$Res> {
  factory _$DashboardCopyWith(_Dashboard value, $Res Function(_Dashboard) _then) = __$DashboardCopyWithImpl;
@override @useResult
$Res call({
 String month,@JsonKey(unknownEnumValue: DashboardScope.self) DashboardScope scope, SalesTotal sales, SalesTotal previousMonth, ClosedOpportunities opportunitiesClosed, List<StageLoad> openByStage, CommissionTotals commission, bool goalsEnabled, GoalProgress? goal, List<RankEntry> ranking
});


@override $SalesTotalCopyWith<$Res> get sales;@override $SalesTotalCopyWith<$Res> get previousMonth;@override $ClosedOpportunitiesCopyWith<$Res> get opportunitiesClosed;@override $CommissionTotalsCopyWith<$Res> get commission;@override $GoalProgressCopyWith<$Res>? get goal;

}
/// @nodoc
class __$DashboardCopyWithImpl<$Res>
    implements _$DashboardCopyWith<$Res> {
  __$DashboardCopyWithImpl(this._self, this._then);

  final _Dashboard _self;
  final $Res Function(_Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? scope = null,Object? sales = null,Object? previousMonth = null,Object? opportunitiesClosed = null,Object? openByStage = null,Object? commission = null,Object? goalsEnabled = null,Object? goal = freezed,Object? ranking = null,}) {
  return _then(_Dashboard(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as DashboardScope,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as SalesTotal,previousMonth: null == previousMonth ? _self.previousMonth : previousMonth // ignore: cast_nullable_to_non_nullable
as SalesTotal,opportunitiesClosed: null == opportunitiesClosed ? _self.opportunitiesClosed : opportunitiesClosed // ignore: cast_nullable_to_non_nullable
as ClosedOpportunities,openByStage: null == openByStage ? _self._openByStage : openByStage // ignore: cast_nullable_to_non_nullable
as List<StageLoad>,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as CommissionTotals,goalsEnabled: null == goalsEnabled ? _self.goalsEnabled : goalsEnabled // ignore: cast_nullable_to_non_nullable
as bool,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as GoalProgress?,ranking: null == ranking ? _self._ranking : ranking // ignore: cast_nullable_to_non_nullable
as List<RankEntry>,
  ));
}

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesTotalCopyWith<$Res> get sales {
  
  return $SalesTotalCopyWith<$Res>(_self.sales, (value) {
    return _then(_self.copyWith(sales: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesTotalCopyWith<$Res> get previousMonth {
  
  return $SalesTotalCopyWith<$Res>(_self.previousMonth, (value) {
    return _then(_self.copyWith(previousMonth: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClosedOpportunitiesCopyWith<$Res> get opportunitiesClosed {
  
  return $ClosedOpportunitiesCopyWith<$Res>(_self.opportunitiesClosed, (value) {
    return _then(_self.copyWith(opportunitiesClosed: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommissionTotalsCopyWith<$Res> get commission {
  
  return $CommissionTotalsCopyWith<$Res>(_self.commission, (value) {
    return _then(_self.copyWith(commission: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalProgressCopyWith<$Res>? get goal {
    if (_self.goal == null) {
    return null;
  }

  return $GoalProgressCopyWith<$Res>(_self.goal!, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// @nodoc
mixin _$MemberGoal {

 String get memberId; String get name; String get role;@MoneyJsonConverter() Money? get target;@MoneyJsonConverter() Money get achieved; int? get percent; int get version;
/// Create a copy of MemberGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberGoalCopyWith<MemberGoal> get copyWith => _$MemberGoalCopyWithImpl<MemberGoal>(this as MemberGoal, _$identity);

  /// Serializes this MemberGoal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberGoal&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.target, target) || other.target == target)&&(identical(other.achieved, achieved) || other.achieved == achieved)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,name,role,target,achieved,percent,version);

@override
String toString() {
  return 'MemberGoal(memberId: $memberId, name: $name, role: $role, target: $target, achieved: $achieved, percent: $percent, version: $version)';
}


}

/// @nodoc
abstract mixin class $MemberGoalCopyWith<$Res>  {
  factory $MemberGoalCopyWith(MemberGoal value, $Res Function(MemberGoal) _then) = _$MemberGoalCopyWithImpl;
@useResult
$Res call({
 String memberId, String name, String role,@MoneyJsonConverter() Money? target,@MoneyJsonConverter() Money achieved, int? percent, int version
});




}
/// @nodoc
class _$MemberGoalCopyWithImpl<$Res>
    implements $MemberGoalCopyWith<$Res> {
  _$MemberGoalCopyWithImpl(this._self, this._then);

  final MemberGoal _self;
  final $Res Function(MemberGoal) _then;

/// Create a copy of MemberGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? name = null,Object? role = null,Object? target = freezed,Object? achieved = null,Object? percent = freezed,Object? version = null,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Money?,achieved: null == achieved ? _self.achieved : achieved // ignore: cast_nullable_to_non_nullable
as Money,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberGoal].
extension MemberGoalPatterns on MemberGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberGoal value)  $default,){
final _that = this;
switch (_that) {
case _MemberGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberGoal value)?  $default,){
final _that = this;
switch (_that) {
case _MemberGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String name,  String role, @MoneyJsonConverter()  Money? target, @MoneyJsonConverter()  Money achieved,  int? percent,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberGoal() when $default != null:
return $default(_that.memberId,_that.name,_that.role,_that.target,_that.achieved,_that.percent,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String name,  String role, @MoneyJsonConverter()  Money? target, @MoneyJsonConverter()  Money achieved,  int? percent,  int version)  $default,) {final _that = this;
switch (_that) {
case _MemberGoal():
return $default(_that.memberId,_that.name,_that.role,_that.target,_that.achieved,_that.percent,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String name,  String role, @MoneyJsonConverter()  Money? target, @MoneyJsonConverter()  Money achieved,  int? percent,  int version)?  $default,) {final _that = this;
switch (_that) {
case _MemberGoal() when $default != null:
return $default(_that.memberId,_that.name,_that.role,_that.target,_that.achieved,_that.percent,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberGoal implements MemberGoal {
  const _MemberGoal({required this.memberId, required this.name, required this.role, @MoneyJsonConverter() this.target, @MoneyJsonConverter() required this.achieved, this.percent, required this.version});
  factory _MemberGoal.fromJson(Map<String, dynamic> json) => _$MemberGoalFromJson(json);

@override final  String memberId;
@override final  String name;
@override final  String role;
@override@MoneyJsonConverter() final  Money? target;
@override@MoneyJsonConverter() final  Money achieved;
@override final  int? percent;
@override final  int version;

/// Create a copy of MemberGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberGoalCopyWith<_MemberGoal> get copyWith => __$MemberGoalCopyWithImpl<_MemberGoal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberGoalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberGoal&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.target, target) || other.target == target)&&(identical(other.achieved, achieved) || other.achieved == achieved)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,name,role,target,achieved,percent,version);

@override
String toString() {
  return 'MemberGoal(memberId: $memberId, name: $name, role: $role, target: $target, achieved: $achieved, percent: $percent, version: $version)';
}


}

/// @nodoc
abstract mixin class _$MemberGoalCopyWith<$Res> implements $MemberGoalCopyWith<$Res> {
  factory _$MemberGoalCopyWith(_MemberGoal value, $Res Function(_MemberGoal) _then) = __$MemberGoalCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String name, String role,@MoneyJsonConverter() Money? target,@MoneyJsonConverter() Money achieved, int? percent, int version
});




}
/// @nodoc
class __$MemberGoalCopyWithImpl<$Res>
    implements _$MemberGoalCopyWith<$Res> {
  __$MemberGoalCopyWithImpl(this._self, this._then);

  final _MemberGoal _self;
  final $Res Function(_MemberGoal) _then;

/// Create a copy of MemberGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? name = null,Object? role = null,Object? target = freezed,Object? achieved = null,Object? percent = freezed,Object? version = null,}) {
  return _then(_MemberGoal(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Money?,achieved: null == achieved ? _self.achieved : achieved // ignore: cast_nullable_to_non_nullable
as Money,percent: freezed == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Goals {

 String get month; bool get enabled; bool get editable; List<MemberGoal> get goals;
/// Create a copy of Goals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalsCopyWith<Goals> get copyWith => _$GoalsCopyWithImpl<Goals>(this as Goals, _$identity);

  /// Serializes this Goals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Goals&&(identical(other.month, month) || other.month == month)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.editable, editable) || other.editable == editable)&&const DeepCollectionEquality().equals(other.goals, goals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,enabled,editable,const DeepCollectionEquality().hash(goals));

@override
String toString() {
  return 'Goals(month: $month, enabled: $enabled, editable: $editable, goals: $goals)';
}


}

/// @nodoc
abstract mixin class $GoalsCopyWith<$Res>  {
  factory $GoalsCopyWith(Goals value, $Res Function(Goals) _then) = _$GoalsCopyWithImpl;
@useResult
$Res call({
 String month, bool enabled, bool editable, List<MemberGoal> goals
});




}
/// @nodoc
class _$GoalsCopyWithImpl<$Res>
    implements $GoalsCopyWith<$Res> {
  _$GoalsCopyWithImpl(this._self, this._then);

  final Goals _self;
  final $Res Function(Goals) _then;

/// Create a copy of Goals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? enabled = null,Object? editable = null,Object? goals = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,editable: null == editable ? _self.editable : editable // ignore: cast_nullable_to_non_nullable
as bool,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<MemberGoal>,
  ));
}

}


/// Adds pattern-matching-related methods to [Goals].
extension GoalsPatterns on Goals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Goals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Goals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Goals value)  $default,){
final _that = this;
switch (_that) {
case _Goals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Goals value)?  $default,){
final _that = this;
switch (_that) {
case _Goals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  bool enabled,  bool editable,  List<MemberGoal> goals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Goals() when $default != null:
return $default(_that.month,_that.enabled,_that.editable,_that.goals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  bool enabled,  bool editable,  List<MemberGoal> goals)  $default,) {final _that = this;
switch (_that) {
case _Goals():
return $default(_that.month,_that.enabled,_that.editable,_that.goals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  bool enabled,  bool editable,  List<MemberGoal> goals)?  $default,) {final _that = this;
switch (_that) {
case _Goals() when $default != null:
return $default(_that.month,_that.enabled,_that.editable,_that.goals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Goals implements Goals {
  const _Goals({required this.month, required this.enabled, required this.editable, required final  List<MemberGoal> goals}): _goals = goals;
  factory _Goals.fromJson(Map<String, dynamic> json) => _$GoalsFromJson(json);

@override final  String month;
@override final  bool enabled;
@override final  bool editable;
 final  List<MemberGoal> _goals;
@override List<MemberGoal> get goals {
  if (_goals is EqualUnmodifiableListView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goals);
}


/// Create a copy of Goals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalsCopyWith<_Goals> get copyWith => __$GoalsCopyWithImpl<_Goals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Goals&&(identical(other.month, month) || other.month == month)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.editable, editable) || other.editable == editable)&&const DeepCollectionEquality().equals(other._goals, _goals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,enabled,editable,const DeepCollectionEquality().hash(_goals));

@override
String toString() {
  return 'Goals(month: $month, enabled: $enabled, editable: $editable, goals: $goals)';
}


}

/// @nodoc
abstract mixin class _$GoalsCopyWith<$Res> implements $GoalsCopyWith<$Res> {
  factory _$GoalsCopyWith(_Goals value, $Res Function(_Goals) _then) = __$GoalsCopyWithImpl;
@override @useResult
$Res call({
 String month, bool enabled, bool editable, List<MemberGoal> goals
});




}
/// @nodoc
class __$GoalsCopyWithImpl<$Res>
    implements _$GoalsCopyWith<$Res> {
  __$GoalsCopyWithImpl(this._self, this._then);

  final _Goals _self;
  final $Res Function(_Goals) _then;

/// Create a copy of Goals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? enabled = null,Object? editable = null,Object? goals = null,}) {
  return _then(_Goals(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,editable: null == editable ? _self.editable : editable // ignore: cast_nullable_to_non_nullable
as bool,goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as List<MemberGoal>,
  ));
}


}

// dart format on
