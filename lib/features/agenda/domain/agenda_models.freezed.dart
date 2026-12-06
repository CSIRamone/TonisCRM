// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agenda_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgendaCheckin {

 DateTime get at; double get latitude; double get longitude; int? get accuracyMeters;
/// Create a copy of AgendaCheckin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgendaCheckinCopyWith<AgendaCheckin> get copyWith => _$AgendaCheckinCopyWithImpl<AgendaCheckin>(this as AgendaCheckin, _$identity);

  /// Serializes this AgendaCheckin to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgendaCheckin&&(identical(other.at, at) || other.at == at)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.accuracyMeters, accuracyMeters) || other.accuracyMeters == accuracyMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,at,latitude,longitude,accuracyMeters);

@override
String toString() {
  return 'AgendaCheckin(at: $at, latitude: $latitude, longitude: $longitude, accuracyMeters: $accuracyMeters)';
}


}

/// @nodoc
abstract mixin class $AgendaCheckinCopyWith<$Res>  {
  factory $AgendaCheckinCopyWith(AgendaCheckin value, $Res Function(AgendaCheckin) _then) = _$AgendaCheckinCopyWithImpl;
@useResult
$Res call({
 DateTime at, double latitude, double longitude, int? accuracyMeters
});




}
/// @nodoc
class _$AgendaCheckinCopyWithImpl<$Res>
    implements $AgendaCheckinCopyWith<$Res> {
  _$AgendaCheckinCopyWithImpl(this._self, this._then);

  final AgendaCheckin _self;
  final $Res Function(AgendaCheckin) _then;

/// Create a copy of AgendaCheckin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = null,Object? latitude = null,Object? longitude = null,Object? accuracyMeters = freezed,}) {
  return _then(_self.copyWith(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,accuracyMeters: freezed == accuracyMeters ? _self.accuracyMeters : accuracyMeters // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgendaCheckin].
extension AgendaCheckinPatterns on AgendaCheckin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgendaCheckin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgendaCheckin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgendaCheckin value)  $default,){
final _that = this;
switch (_that) {
case _AgendaCheckin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgendaCheckin value)?  $default,){
final _that = this;
switch (_that) {
case _AgendaCheckin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime at,  double latitude,  double longitude,  int? accuracyMeters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgendaCheckin() when $default != null:
return $default(_that.at,_that.latitude,_that.longitude,_that.accuracyMeters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime at,  double latitude,  double longitude,  int? accuracyMeters)  $default,) {final _that = this;
switch (_that) {
case _AgendaCheckin():
return $default(_that.at,_that.latitude,_that.longitude,_that.accuracyMeters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime at,  double latitude,  double longitude,  int? accuracyMeters)?  $default,) {final _that = this;
switch (_that) {
case _AgendaCheckin() when $default != null:
return $default(_that.at,_that.latitude,_that.longitude,_that.accuracyMeters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgendaCheckin implements AgendaCheckin {
  const _AgendaCheckin({required this.at, required this.latitude, required this.longitude, this.accuracyMeters});
  factory _AgendaCheckin.fromJson(Map<String, dynamic> json) => _$AgendaCheckinFromJson(json);

@override final  DateTime at;
@override final  double latitude;
@override final  double longitude;
@override final  int? accuracyMeters;

/// Create a copy of AgendaCheckin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgendaCheckinCopyWith<_AgendaCheckin> get copyWith => __$AgendaCheckinCopyWithImpl<_AgendaCheckin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgendaCheckinToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgendaCheckin&&(identical(other.at, at) || other.at == at)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.accuracyMeters, accuracyMeters) || other.accuracyMeters == accuracyMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,at,latitude,longitude,accuracyMeters);

@override
String toString() {
  return 'AgendaCheckin(at: $at, latitude: $latitude, longitude: $longitude, accuracyMeters: $accuracyMeters)';
}


}

/// @nodoc
abstract mixin class _$AgendaCheckinCopyWith<$Res> implements $AgendaCheckinCopyWith<$Res> {
  factory _$AgendaCheckinCopyWith(_AgendaCheckin value, $Res Function(_AgendaCheckin) _then) = __$AgendaCheckinCopyWithImpl;
@override @useResult
$Res call({
 DateTime at, double latitude, double longitude, int? accuracyMeters
});




}
/// @nodoc
class __$AgendaCheckinCopyWithImpl<$Res>
    implements _$AgendaCheckinCopyWith<$Res> {
  __$AgendaCheckinCopyWithImpl(this._self, this._then);

  final _AgendaCheckin _self;
  final $Res Function(_AgendaCheckin) _then;

/// Create a copy of AgendaCheckin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = null,Object? latitude = null,Object? longitude = null,Object? accuracyMeters = freezed,}) {
  return _then(_AgendaCheckin(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,accuracyMeters: freezed == accuracyMeters ? _self.accuracyMeters : accuracyMeters // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AgendaItem {

 String get itemId;@JsonKey(unknownEnumValue: AgendaKind.task) AgendaKind get kind; String get title; String? get notes; String? get customerId; String? get customerName; String? get opportunityId; String get ownerId; String? get ownerName; DateTime get startsAt; int get durationMinutes; int? get remindMinutes;@JsonKey(unknownEnumValue: AgendaStatus.open) AgendaStatus get status; String? get outcome; DateTime? get doneAt; String? get seriesId; AgendaCheckin? get checkin; int get version;
/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgendaItemCopyWith<AgendaItem> get copyWith => _$AgendaItemCopyWithImpl<AgendaItem>(this as AgendaItem, _$identity);

  /// Serializes this AgendaItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgendaItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.remindMinutes, remindMinutes) || other.remindMinutes == remindMinutes)&&(identical(other.status, status) || other.status == status)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.doneAt, doneAt) || other.doneAt == doneAt)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.checkin, checkin) || other.checkin == checkin)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,kind,title,notes,customerId,customerName,opportunityId,ownerId,ownerName,startsAt,durationMinutes,remindMinutes,status,outcome,doneAt,seriesId,checkin,version);

@override
String toString() {
  return 'AgendaItem(itemId: $itemId, kind: $kind, title: $title, notes: $notes, customerId: $customerId, customerName: $customerName, opportunityId: $opportunityId, ownerId: $ownerId, ownerName: $ownerName, startsAt: $startsAt, durationMinutes: $durationMinutes, remindMinutes: $remindMinutes, status: $status, outcome: $outcome, doneAt: $doneAt, seriesId: $seriesId, checkin: $checkin, version: $version)';
}


}

/// @nodoc
abstract mixin class $AgendaItemCopyWith<$Res>  {
  factory $AgendaItemCopyWith(AgendaItem value, $Res Function(AgendaItem) _then) = _$AgendaItemCopyWithImpl;
@useResult
$Res call({
 String itemId,@JsonKey(unknownEnumValue: AgendaKind.task) AgendaKind kind, String title, String? notes, String? customerId, String? customerName, String? opportunityId, String ownerId, String? ownerName, DateTime startsAt, int durationMinutes, int? remindMinutes,@JsonKey(unknownEnumValue: AgendaStatus.open) AgendaStatus status, String? outcome, DateTime? doneAt, String? seriesId, AgendaCheckin? checkin, int version
});


$AgendaCheckinCopyWith<$Res>? get checkin;

}
/// @nodoc
class _$AgendaItemCopyWithImpl<$Res>
    implements $AgendaItemCopyWith<$Res> {
  _$AgendaItemCopyWithImpl(this._self, this._then);

  final AgendaItem _self;
  final $Res Function(AgendaItem) _then;

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? kind = null,Object? title = null,Object? notes = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? opportunityId = freezed,Object? ownerId = null,Object? ownerName = freezed,Object? startsAt = null,Object? durationMinutes = null,Object? remindMinutes = freezed,Object? status = null,Object? outcome = freezed,Object? doneAt = freezed,Object? seriesId = freezed,Object? checkin = freezed,Object? version = null,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AgendaKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,opportunityId: freezed == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,remindMinutes: freezed == remindMinutes ? _self.remindMinutes : remindMinutes // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AgendaStatus,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,doneAt: freezed == doneAt ? _self.doneAt : doneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String?,checkin: freezed == checkin ? _self.checkin : checkin // ignore: cast_nullable_to_non_nullable
as AgendaCheckin?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgendaCheckinCopyWith<$Res>? get checkin {
    if (_self.checkin == null) {
    return null;
  }

  return $AgendaCheckinCopyWith<$Res>(_self.checkin!, (value) {
    return _then(_self.copyWith(checkin: value));
  });
}
}


/// Adds pattern-matching-related methods to [AgendaItem].
extension AgendaItemPatterns on AgendaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgendaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgendaItem value)  $default,){
final _that = this;
switch (_that) {
case _AgendaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgendaItem value)?  $default,){
final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId, @JsonKey(unknownEnumValue: AgendaKind.task)  AgendaKind kind,  String title,  String? notes,  String? customerId,  String? customerName,  String? opportunityId,  String ownerId,  String? ownerName,  DateTime startsAt,  int durationMinutes,  int? remindMinutes, @JsonKey(unknownEnumValue: AgendaStatus.open)  AgendaStatus status,  String? outcome,  DateTime? doneAt,  String? seriesId,  AgendaCheckin? checkin,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
return $default(_that.itemId,_that.kind,_that.title,_that.notes,_that.customerId,_that.customerName,_that.opportunityId,_that.ownerId,_that.ownerName,_that.startsAt,_that.durationMinutes,_that.remindMinutes,_that.status,_that.outcome,_that.doneAt,_that.seriesId,_that.checkin,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId, @JsonKey(unknownEnumValue: AgendaKind.task)  AgendaKind kind,  String title,  String? notes,  String? customerId,  String? customerName,  String? opportunityId,  String ownerId,  String? ownerName,  DateTime startsAt,  int durationMinutes,  int? remindMinutes, @JsonKey(unknownEnumValue: AgendaStatus.open)  AgendaStatus status,  String? outcome,  DateTime? doneAt,  String? seriesId,  AgendaCheckin? checkin,  int version)  $default,) {final _that = this;
switch (_that) {
case _AgendaItem():
return $default(_that.itemId,_that.kind,_that.title,_that.notes,_that.customerId,_that.customerName,_that.opportunityId,_that.ownerId,_that.ownerName,_that.startsAt,_that.durationMinutes,_that.remindMinutes,_that.status,_that.outcome,_that.doneAt,_that.seriesId,_that.checkin,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId, @JsonKey(unknownEnumValue: AgendaKind.task)  AgendaKind kind,  String title,  String? notes,  String? customerId,  String? customerName,  String? opportunityId,  String ownerId,  String? ownerName,  DateTime startsAt,  int durationMinutes,  int? remindMinutes, @JsonKey(unknownEnumValue: AgendaStatus.open)  AgendaStatus status,  String? outcome,  DateTime? doneAt,  String? seriesId,  AgendaCheckin? checkin,  int version)?  $default,) {final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
return $default(_that.itemId,_that.kind,_that.title,_that.notes,_that.customerId,_that.customerName,_that.opportunityId,_that.ownerId,_that.ownerName,_that.startsAt,_that.durationMinutes,_that.remindMinutes,_that.status,_that.outcome,_that.doneAt,_that.seriesId,_that.checkin,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgendaItem implements AgendaItem {
  const _AgendaItem({required this.itemId, @JsonKey(unknownEnumValue: AgendaKind.task) required this.kind, required this.title, this.notes, this.customerId, this.customerName, this.opportunityId, required this.ownerId, this.ownerName, required this.startsAt, required this.durationMinutes, this.remindMinutes, @JsonKey(unknownEnumValue: AgendaStatus.open) required this.status, this.outcome, this.doneAt, this.seriesId, this.checkin, required this.version});
  factory _AgendaItem.fromJson(Map<String, dynamic> json) => _$AgendaItemFromJson(json);

@override final  String itemId;
@override@JsonKey(unknownEnumValue: AgendaKind.task) final  AgendaKind kind;
@override final  String title;
@override final  String? notes;
@override final  String? customerId;
@override final  String? customerName;
@override final  String? opportunityId;
@override final  String ownerId;
@override final  String? ownerName;
@override final  DateTime startsAt;
@override final  int durationMinutes;
@override final  int? remindMinutes;
@override@JsonKey(unknownEnumValue: AgendaStatus.open) final  AgendaStatus status;
@override final  String? outcome;
@override final  DateTime? doneAt;
@override final  String? seriesId;
@override final  AgendaCheckin? checkin;
@override final  int version;

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgendaItemCopyWith<_AgendaItem> get copyWith => __$AgendaItemCopyWithImpl<_AgendaItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgendaItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgendaItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.remindMinutes, remindMinutes) || other.remindMinutes == remindMinutes)&&(identical(other.status, status) || other.status == status)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.doneAt, doneAt) || other.doneAt == doneAt)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.checkin, checkin) || other.checkin == checkin)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,kind,title,notes,customerId,customerName,opportunityId,ownerId,ownerName,startsAt,durationMinutes,remindMinutes,status,outcome,doneAt,seriesId,checkin,version);

@override
String toString() {
  return 'AgendaItem(itemId: $itemId, kind: $kind, title: $title, notes: $notes, customerId: $customerId, customerName: $customerName, opportunityId: $opportunityId, ownerId: $ownerId, ownerName: $ownerName, startsAt: $startsAt, durationMinutes: $durationMinutes, remindMinutes: $remindMinutes, status: $status, outcome: $outcome, doneAt: $doneAt, seriesId: $seriesId, checkin: $checkin, version: $version)';
}


}

/// @nodoc
abstract mixin class _$AgendaItemCopyWith<$Res> implements $AgendaItemCopyWith<$Res> {
  factory _$AgendaItemCopyWith(_AgendaItem value, $Res Function(_AgendaItem) _then) = __$AgendaItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId,@JsonKey(unknownEnumValue: AgendaKind.task) AgendaKind kind, String title, String? notes, String? customerId, String? customerName, String? opportunityId, String ownerId, String? ownerName, DateTime startsAt, int durationMinutes, int? remindMinutes,@JsonKey(unknownEnumValue: AgendaStatus.open) AgendaStatus status, String? outcome, DateTime? doneAt, String? seriesId, AgendaCheckin? checkin, int version
});


@override $AgendaCheckinCopyWith<$Res>? get checkin;

}
/// @nodoc
class __$AgendaItemCopyWithImpl<$Res>
    implements _$AgendaItemCopyWith<$Res> {
  __$AgendaItemCopyWithImpl(this._self, this._then);

  final _AgendaItem _self;
  final $Res Function(_AgendaItem) _then;

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? kind = null,Object? title = null,Object? notes = freezed,Object? customerId = freezed,Object? customerName = freezed,Object? opportunityId = freezed,Object? ownerId = null,Object? ownerName = freezed,Object? startsAt = null,Object? durationMinutes = null,Object? remindMinutes = freezed,Object? status = null,Object? outcome = freezed,Object? doneAt = freezed,Object? seriesId = freezed,Object? checkin = freezed,Object? version = null,}) {
  return _then(_AgendaItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AgendaKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,opportunityId: freezed == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,remindMinutes: freezed == remindMinutes ? _self.remindMinutes : remindMinutes // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AgendaStatus,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,doneAt: freezed == doneAt ? _self.doneAt : doneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String?,checkin: freezed == checkin ? _self.checkin : checkin // ignore: cast_nullable_to_non_nullable
as AgendaCheckin?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgendaCheckinCopyWith<$Res>? get checkin {
    if (_self.checkin == null) {
    return null;
  }

  return $AgendaCheckinCopyWith<$Res>(_self.checkin!, (value) {
    return _then(_self.copyWith(checkin: value));
  });
}
}

// dart format on
