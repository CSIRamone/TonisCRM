// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pipeline_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PipelineStage {

 String get stageId; String get name; int get position;
/// Create a copy of PipelineStage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PipelineStageCopyWith<PipelineStage> get copyWith => _$PipelineStageCopyWithImpl<PipelineStage>(this as PipelineStage, _$identity);

  /// Serializes this PipelineStage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PipelineStage&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stageId,name,position);

@override
String toString() {
  return 'PipelineStage(stageId: $stageId, name: $name, position: $position)';
}


}

/// @nodoc
abstract mixin class $PipelineStageCopyWith<$Res>  {
  factory $PipelineStageCopyWith(PipelineStage value, $Res Function(PipelineStage) _then) = _$PipelineStageCopyWithImpl;
@useResult
$Res call({
 String stageId, String name, int position
});




}
/// @nodoc
class _$PipelineStageCopyWithImpl<$Res>
    implements $PipelineStageCopyWith<$Res> {
  _$PipelineStageCopyWithImpl(this._self, this._then);

  final PipelineStage _self;
  final $Res Function(PipelineStage) _then;

/// Create a copy of PipelineStage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stageId = null,Object? name = null,Object? position = null,}) {
  return _then(_self.copyWith(
stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PipelineStage].
extension PipelineStagePatterns on PipelineStage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PipelineStage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PipelineStage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PipelineStage value)  $default,){
final _that = this;
switch (_that) {
case _PipelineStage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PipelineStage value)?  $default,){
final _that = this;
switch (_that) {
case _PipelineStage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stageId,  String name,  int position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PipelineStage() when $default != null:
return $default(_that.stageId,_that.name,_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stageId,  String name,  int position)  $default,) {final _that = this;
switch (_that) {
case _PipelineStage():
return $default(_that.stageId,_that.name,_that.position);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stageId,  String name,  int position)?  $default,) {final _that = this;
switch (_that) {
case _PipelineStage() when $default != null:
return $default(_that.stageId,_that.name,_that.position);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PipelineStage implements PipelineStage {
  const _PipelineStage({required this.stageId, required this.name, required this.position});
  factory _PipelineStage.fromJson(Map<String, dynamic> json) => _$PipelineStageFromJson(json);

@override final  String stageId;
@override final  String name;
@override final  int position;

/// Create a copy of PipelineStage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PipelineStageCopyWith<_PipelineStage> get copyWith => __$PipelineStageCopyWithImpl<_PipelineStage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PipelineStageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PipelineStage&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stageId,name,position);

@override
String toString() {
  return 'PipelineStage(stageId: $stageId, name: $name, position: $position)';
}


}

/// @nodoc
abstract mixin class _$PipelineStageCopyWith<$Res> implements $PipelineStageCopyWith<$Res> {
  factory _$PipelineStageCopyWith(_PipelineStage value, $Res Function(_PipelineStage) _then) = __$PipelineStageCopyWithImpl;
@override @useResult
$Res call({
 String stageId, String name, int position
});




}
/// @nodoc
class __$PipelineStageCopyWithImpl<$Res>
    implements _$PipelineStageCopyWith<$Res> {
  __$PipelineStageCopyWithImpl(this._self, this._then);

  final _PipelineStage _self;
  final $Res Function(_PipelineStage) _then;

/// Create a copy of PipelineStage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stageId = null,Object? name = null,Object? position = null,}) {
  return _then(_PipelineStage(
stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OpportunitySummary {

 String get opportunityId; String get customerId; String? get customerName; String get ownerId; String? get ownerName; String get stageId; String get title;@MoneyJsonConverter() Money get estimated; DateTime? get expectedCloseDate;@JsonKey(unknownEnumValue: OpportunityStatus.open) OpportunityStatus get status; DateTime get updatedAt;
/// Create a copy of OpportunitySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunitySummaryCopyWith<OpportunitySummary> get copyWith => _$OpportunitySummaryCopyWithImpl<OpportunitySummary>(this as OpportunitySummary, _$identity);

  /// Serializes this OpportunitySummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunitySummary&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.title, title) || other.title == title)&&(identical(other.estimated, estimated) || other.estimated == estimated)&&(identical(other.expectedCloseDate, expectedCloseDate) || other.expectedCloseDate == expectedCloseDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,opportunityId,customerId,customerName,ownerId,ownerName,stageId,title,estimated,expectedCloseDate,status,updatedAt);

@override
String toString() {
  return 'OpportunitySummary(opportunityId: $opportunityId, customerId: $customerId, customerName: $customerName, ownerId: $ownerId, ownerName: $ownerName, stageId: $stageId, title: $title, estimated: $estimated, expectedCloseDate: $expectedCloseDate, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $OpportunitySummaryCopyWith<$Res>  {
  factory $OpportunitySummaryCopyWith(OpportunitySummary value, $Res Function(OpportunitySummary) _then) = _$OpportunitySummaryCopyWithImpl;
@useResult
$Res call({
 String opportunityId, String customerId, String? customerName, String ownerId, String? ownerName, String stageId, String title,@MoneyJsonConverter() Money estimated, DateTime? expectedCloseDate,@JsonKey(unknownEnumValue: OpportunityStatus.open) OpportunityStatus status, DateTime updatedAt
});




}
/// @nodoc
class _$OpportunitySummaryCopyWithImpl<$Res>
    implements $OpportunitySummaryCopyWith<$Res> {
  _$OpportunitySummaryCopyWithImpl(this._self, this._then);

  final OpportunitySummary _self;
  final $Res Function(OpportunitySummary) _then;

/// Create a copy of OpportunitySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? opportunityId = null,Object? customerId = null,Object? customerName = freezed,Object? ownerId = null,Object? ownerName = freezed,Object? stageId = null,Object? title = null,Object? estimated = null,Object? expectedCloseDate = freezed,Object? status = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
opportunityId: null == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,estimated: null == estimated ? _self.estimated : estimated // ignore: cast_nullable_to_non_nullable
as Money,expectedCloseDate: freezed == expectedCloseDate ? _self.expectedCloseDate : expectedCloseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OpportunityStatus,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OpportunitySummary].
extension OpportunitySummaryPatterns on OpportunitySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunitySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunitySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunitySummary value)  $default,){
final _that = this;
switch (_that) {
case _OpportunitySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunitySummary value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunitySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String opportunityId,  String customerId,  String? customerName,  String ownerId,  String? ownerName,  String stageId,  String title, @MoneyJsonConverter()  Money estimated,  DateTime? expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open)  OpportunityStatus status,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunitySummary() when $default != null:
return $default(_that.opportunityId,_that.customerId,_that.customerName,_that.ownerId,_that.ownerName,_that.stageId,_that.title,_that.estimated,_that.expectedCloseDate,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String opportunityId,  String customerId,  String? customerName,  String ownerId,  String? ownerName,  String stageId,  String title, @MoneyJsonConverter()  Money estimated,  DateTime? expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open)  OpportunityStatus status,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _OpportunitySummary():
return $default(_that.opportunityId,_that.customerId,_that.customerName,_that.ownerId,_that.ownerName,_that.stageId,_that.title,_that.estimated,_that.expectedCloseDate,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String opportunityId,  String customerId,  String? customerName,  String ownerId,  String? ownerName,  String stageId,  String title, @MoneyJsonConverter()  Money estimated,  DateTime? expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open)  OpportunityStatus status,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _OpportunitySummary() when $default != null:
return $default(_that.opportunityId,_that.customerId,_that.customerName,_that.ownerId,_that.ownerName,_that.stageId,_that.title,_that.estimated,_that.expectedCloseDate,_that.status,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpportunitySummary implements OpportunitySummary {
  const _OpportunitySummary({required this.opportunityId, required this.customerId, this.customerName, required this.ownerId, this.ownerName, required this.stageId, required this.title, @MoneyJsonConverter() required this.estimated, this.expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open) required this.status, required this.updatedAt});
  factory _OpportunitySummary.fromJson(Map<String, dynamic> json) => _$OpportunitySummaryFromJson(json);

@override final  String opportunityId;
@override final  String customerId;
@override final  String? customerName;
@override final  String ownerId;
@override final  String? ownerName;
@override final  String stageId;
@override final  String title;
@override@MoneyJsonConverter() final  Money estimated;
@override final  DateTime? expectedCloseDate;
@override@JsonKey(unknownEnumValue: OpportunityStatus.open) final  OpportunityStatus status;
@override final  DateTime updatedAt;

/// Create a copy of OpportunitySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunitySummaryCopyWith<_OpportunitySummary> get copyWith => __$OpportunitySummaryCopyWithImpl<_OpportunitySummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpportunitySummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunitySummary&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.title, title) || other.title == title)&&(identical(other.estimated, estimated) || other.estimated == estimated)&&(identical(other.expectedCloseDate, expectedCloseDate) || other.expectedCloseDate == expectedCloseDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,opportunityId,customerId,customerName,ownerId,ownerName,stageId,title,estimated,expectedCloseDate,status,updatedAt);

@override
String toString() {
  return 'OpportunitySummary(opportunityId: $opportunityId, customerId: $customerId, customerName: $customerName, ownerId: $ownerId, ownerName: $ownerName, stageId: $stageId, title: $title, estimated: $estimated, expectedCloseDate: $expectedCloseDate, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OpportunitySummaryCopyWith<$Res> implements $OpportunitySummaryCopyWith<$Res> {
  factory _$OpportunitySummaryCopyWith(_OpportunitySummary value, $Res Function(_OpportunitySummary) _then) = __$OpportunitySummaryCopyWithImpl;
@override @useResult
$Res call({
 String opportunityId, String customerId, String? customerName, String ownerId, String? ownerName, String stageId, String title,@MoneyJsonConverter() Money estimated, DateTime? expectedCloseDate,@JsonKey(unknownEnumValue: OpportunityStatus.open) OpportunityStatus status, DateTime updatedAt
});




}
/// @nodoc
class __$OpportunitySummaryCopyWithImpl<$Res>
    implements _$OpportunitySummaryCopyWith<$Res> {
  __$OpportunitySummaryCopyWithImpl(this._self, this._then);

  final _OpportunitySummary _self;
  final $Res Function(_OpportunitySummary) _then;

/// Create a copy of OpportunitySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? opportunityId = null,Object? customerId = null,Object? customerName = freezed,Object? ownerId = null,Object? ownerName = freezed,Object? stageId = null,Object? title = null,Object? estimated = null,Object? expectedCloseDate = freezed,Object? status = null,Object? updatedAt = null,}) {
  return _then(_OpportunitySummary(
opportunityId: null == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,estimated: null == estimated ? _self.estimated : estimated // ignore: cast_nullable_to_non_nullable
as Money,expectedCloseDate: freezed == expectedCloseDate ? _self.expectedCloseDate : expectedCloseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OpportunityStatus,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$OpportunityActivity {

 String get activityId;@JsonKey(unknownEnumValue: ActivityKind.note) ActivityKind get kind; String? get body; bool get redacted; String? get fromStageName; String? get toStageName; String get actorId; String? get actorName; DateTime get createdAt;
/// Create a copy of OpportunityActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityActivityCopyWith<OpportunityActivity> get copyWith => _$OpportunityActivityCopyWithImpl<OpportunityActivity>(this as OpportunityActivity, _$identity);

  /// Serializes this OpportunityActivity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpportunityActivity&&(identical(other.activityId, activityId) || other.activityId == activityId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.body, body) || other.body == body)&&(identical(other.redacted, redacted) || other.redacted == redacted)&&(identical(other.fromStageName, fromStageName) || other.fromStageName == fromStageName)&&(identical(other.toStageName, toStageName) || other.toStageName == toStageName)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,activityId,kind,body,redacted,fromStageName,toStageName,actorId,actorName,createdAt);

@override
String toString() {
  return 'OpportunityActivity(activityId: $activityId, kind: $kind, body: $body, redacted: $redacted, fromStageName: $fromStageName, toStageName: $toStageName, actorId: $actorId, actorName: $actorName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OpportunityActivityCopyWith<$Res>  {
  factory $OpportunityActivityCopyWith(OpportunityActivity value, $Res Function(OpportunityActivity) _then) = _$OpportunityActivityCopyWithImpl;
@useResult
$Res call({
 String activityId,@JsonKey(unknownEnumValue: ActivityKind.note) ActivityKind kind, String? body, bool redacted, String? fromStageName, String? toStageName, String actorId, String? actorName, DateTime createdAt
});




}
/// @nodoc
class _$OpportunityActivityCopyWithImpl<$Res>
    implements $OpportunityActivityCopyWith<$Res> {
  _$OpportunityActivityCopyWithImpl(this._self, this._then);

  final OpportunityActivity _self;
  final $Res Function(OpportunityActivity) _then;

/// Create a copy of OpportunityActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activityId = null,Object? kind = null,Object? body = freezed,Object? redacted = null,Object? fromStageName = freezed,Object? toStageName = freezed,Object? actorId = null,Object? actorName = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
activityId: null == activityId ? _self.activityId : activityId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ActivityKind,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,redacted: null == redacted ? _self.redacted : redacted // ignore: cast_nullable_to_non_nullable
as bool,fromStageName: freezed == fromStageName ? _self.fromStageName : fromStageName // ignore: cast_nullable_to_non_nullable
as String?,toStageName: freezed == toStageName ? _self.toStageName : toStageName // ignore: cast_nullable_to_non_nullable
as String?,actorId: null == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OpportunityActivity].
extension OpportunityActivityPatterns on OpportunityActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpportunityActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpportunityActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpportunityActivity value)  $default,){
final _that = this;
switch (_that) {
case _OpportunityActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpportunityActivity value)?  $default,){
final _that = this;
switch (_that) {
case _OpportunityActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String activityId, @JsonKey(unknownEnumValue: ActivityKind.note)  ActivityKind kind,  String? body,  bool redacted,  String? fromStageName,  String? toStageName,  String actorId,  String? actorName,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpportunityActivity() when $default != null:
return $default(_that.activityId,_that.kind,_that.body,_that.redacted,_that.fromStageName,_that.toStageName,_that.actorId,_that.actorName,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String activityId, @JsonKey(unknownEnumValue: ActivityKind.note)  ActivityKind kind,  String? body,  bool redacted,  String? fromStageName,  String? toStageName,  String actorId,  String? actorName,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _OpportunityActivity():
return $default(_that.activityId,_that.kind,_that.body,_that.redacted,_that.fromStageName,_that.toStageName,_that.actorId,_that.actorName,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String activityId, @JsonKey(unknownEnumValue: ActivityKind.note)  ActivityKind kind,  String? body,  bool redacted,  String? fromStageName,  String? toStageName,  String actorId,  String? actorName,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OpportunityActivity() when $default != null:
return $default(_that.activityId,_that.kind,_that.body,_that.redacted,_that.fromStageName,_that.toStageName,_that.actorId,_that.actorName,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpportunityActivity implements OpportunityActivity {
  const _OpportunityActivity({required this.activityId, @JsonKey(unknownEnumValue: ActivityKind.note) required this.kind, this.body, this.redacted = false, this.fromStageName, this.toStageName, required this.actorId, this.actorName, required this.createdAt});
  factory _OpportunityActivity.fromJson(Map<String, dynamic> json) => _$OpportunityActivityFromJson(json);

@override final  String activityId;
@override@JsonKey(unknownEnumValue: ActivityKind.note) final  ActivityKind kind;
@override final  String? body;
@override@JsonKey() final  bool redacted;
@override final  String? fromStageName;
@override final  String? toStageName;
@override final  String actorId;
@override final  String? actorName;
@override final  DateTime createdAt;

/// Create a copy of OpportunityActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityActivityCopyWith<_OpportunityActivity> get copyWith => __$OpportunityActivityCopyWithImpl<_OpportunityActivity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpportunityActivityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpportunityActivity&&(identical(other.activityId, activityId) || other.activityId == activityId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.body, body) || other.body == body)&&(identical(other.redacted, redacted) || other.redacted == redacted)&&(identical(other.fromStageName, fromStageName) || other.fromStageName == fromStageName)&&(identical(other.toStageName, toStageName) || other.toStageName == toStageName)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,activityId,kind,body,redacted,fromStageName,toStageName,actorId,actorName,createdAt);

@override
String toString() {
  return 'OpportunityActivity(activityId: $activityId, kind: $kind, body: $body, redacted: $redacted, fromStageName: $fromStageName, toStageName: $toStageName, actorId: $actorId, actorName: $actorName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OpportunityActivityCopyWith<$Res> implements $OpportunityActivityCopyWith<$Res> {
  factory _$OpportunityActivityCopyWith(_OpportunityActivity value, $Res Function(_OpportunityActivity) _then) = __$OpportunityActivityCopyWithImpl;
@override @useResult
$Res call({
 String activityId,@JsonKey(unknownEnumValue: ActivityKind.note) ActivityKind kind, String? body, bool redacted, String? fromStageName, String? toStageName, String actorId, String? actorName, DateTime createdAt
});




}
/// @nodoc
class __$OpportunityActivityCopyWithImpl<$Res>
    implements _$OpportunityActivityCopyWith<$Res> {
  __$OpportunityActivityCopyWithImpl(this._self, this._then);

  final _OpportunityActivity _self;
  final $Res Function(_OpportunityActivity) _then;

/// Create a copy of OpportunityActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activityId = null,Object? kind = null,Object? body = freezed,Object? redacted = null,Object? fromStageName = freezed,Object? toStageName = freezed,Object? actorId = null,Object? actorName = freezed,Object? createdAt = null,}) {
  return _then(_OpportunityActivity(
activityId: null == activityId ? _self.activityId : activityId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ActivityKind,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,redacted: null == redacted ? _self.redacted : redacted // ignore: cast_nullable_to_non_nullable
as bool,fromStageName: freezed == fromStageName ? _self.fromStageName : fromStageName // ignore: cast_nullable_to_non_nullable
as String?,toStageName: freezed == toStageName ? _self.toStageName : toStageName // ignore: cast_nullable_to_non_nullable
as String?,actorId: null == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$Opportunity {

 String get opportunityId; String get customerId; String? get customerName; String get ownerId; String? get ownerName; String get stageId; String? get stageName; String get title;@MoneyJsonConverter() Money get estimated; DateTime? get expectedCloseDate;@JsonKey(unknownEnumValue: OpportunityStatus.open) OpportunityStatus get status;@JsonKey(unknownEnumValue: LostReason.other) LostReason? get lostReason; String? get lostNote; DateTime? get closedAt; int get version; DateTime get createdAt; List<OpportunityActivity> get activities;
/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpportunityCopyWith<Opportunity> get copyWith => _$OpportunityCopyWithImpl<Opportunity>(this as Opportunity, _$identity);

  /// Serializes this Opportunity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Opportunity&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.stageName, stageName) || other.stageName == stageName)&&(identical(other.title, title) || other.title == title)&&(identical(other.estimated, estimated) || other.estimated == estimated)&&(identical(other.expectedCloseDate, expectedCloseDate) || other.expectedCloseDate == expectedCloseDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.lostReason, lostReason) || other.lostReason == lostReason)&&(identical(other.lostNote, lostNote) || other.lostNote == lostNote)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.version, version) || other.version == version)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.activities, activities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,opportunityId,customerId,customerName,ownerId,ownerName,stageId,stageName,title,estimated,expectedCloseDate,status,lostReason,lostNote,closedAt,version,createdAt,const DeepCollectionEquality().hash(activities));

@override
String toString() {
  return 'Opportunity(opportunityId: $opportunityId, customerId: $customerId, customerName: $customerName, ownerId: $ownerId, ownerName: $ownerName, stageId: $stageId, stageName: $stageName, title: $title, estimated: $estimated, expectedCloseDate: $expectedCloseDate, status: $status, lostReason: $lostReason, lostNote: $lostNote, closedAt: $closedAt, version: $version, createdAt: $createdAt, activities: $activities)';
}


}

/// @nodoc
abstract mixin class $OpportunityCopyWith<$Res>  {
  factory $OpportunityCopyWith(Opportunity value, $Res Function(Opportunity) _then) = _$OpportunityCopyWithImpl;
@useResult
$Res call({
 String opportunityId, String customerId, String? customerName, String ownerId, String? ownerName, String stageId, String? stageName, String title,@MoneyJsonConverter() Money estimated, DateTime? expectedCloseDate,@JsonKey(unknownEnumValue: OpportunityStatus.open) OpportunityStatus status,@JsonKey(unknownEnumValue: LostReason.other) LostReason? lostReason, String? lostNote, DateTime? closedAt, int version, DateTime createdAt, List<OpportunityActivity> activities
});




}
/// @nodoc
class _$OpportunityCopyWithImpl<$Res>
    implements $OpportunityCopyWith<$Res> {
  _$OpportunityCopyWithImpl(this._self, this._then);

  final Opportunity _self;
  final $Res Function(Opportunity) _then;

/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? opportunityId = null,Object? customerId = null,Object? customerName = freezed,Object? ownerId = null,Object? ownerName = freezed,Object? stageId = null,Object? stageName = freezed,Object? title = null,Object? estimated = null,Object? expectedCloseDate = freezed,Object? status = null,Object? lostReason = freezed,Object? lostNote = freezed,Object? closedAt = freezed,Object? version = null,Object? createdAt = null,Object? activities = null,}) {
  return _then(_self.copyWith(
opportunityId: null == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,stageName: freezed == stageName ? _self.stageName : stageName // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,estimated: null == estimated ? _self.estimated : estimated // ignore: cast_nullable_to_non_nullable
as Money,expectedCloseDate: freezed == expectedCloseDate ? _self.expectedCloseDate : expectedCloseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OpportunityStatus,lostReason: freezed == lostReason ? _self.lostReason : lostReason // ignore: cast_nullable_to_non_nullable
as LostReason?,lostNote: freezed == lostNote ? _self.lostNote : lostNote // ignore: cast_nullable_to_non_nullable
as String?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<OpportunityActivity>,
  ));
}

}


/// Adds pattern-matching-related methods to [Opportunity].
extension OpportunityPatterns on Opportunity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Opportunity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Opportunity value)  $default,){
final _that = this;
switch (_that) {
case _Opportunity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Opportunity value)?  $default,){
final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String opportunityId,  String customerId,  String? customerName,  String ownerId,  String? ownerName,  String stageId,  String? stageName,  String title, @MoneyJsonConverter()  Money estimated,  DateTime? expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open)  OpportunityStatus status, @JsonKey(unknownEnumValue: LostReason.other)  LostReason? lostReason,  String? lostNote,  DateTime? closedAt,  int version,  DateTime createdAt,  List<OpportunityActivity> activities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
return $default(_that.opportunityId,_that.customerId,_that.customerName,_that.ownerId,_that.ownerName,_that.stageId,_that.stageName,_that.title,_that.estimated,_that.expectedCloseDate,_that.status,_that.lostReason,_that.lostNote,_that.closedAt,_that.version,_that.createdAt,_that.activities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String opportunityId,  String customerId,  String? customerName,  String ownerId,  String? ownerName,  String stageId,  String? stageName,  String title, @MoneyJsonConverter()  Money estimated,  DateTime? expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open)  OpportunityStatus status, @JsonKey(unknownEnumValue: LostReason.other)  LostReason? lostReason,  String? lostNote,  DateTime? closedAt,  int version,  DateTime createdAt,  List<OpportunityActivity> activities)  $default,) {final _that = this;
switch (_that) {
case _Opportunity():
return $default(_that.opportunityId,_that.customerId,_that.customerName,_that.ownerId,_that.ownerName,_that.stageId,_that.stageName,_that.title,_that.estimated,_that.expectedCloseDate,_that.status,_that.lostReason,_that.lostNote,_that.closedAt,_that.version,_that.createdAt,_that.activities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String opportunityId,  String customerId,  String? customerName,  String ownerId,  String? ownerName,  String stageId,  String? stageName,  String title, @MoneyJsonConverter()  Money estimated,  DateTime? expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open)  OpportunityStatus status, @JsonKey(unknownEnumValue: LostReason.other)  LostReason? lostReason,  String? lostNote,  DateTime? closedAt,  int version,  DateTime createdAt,  List<OpportunityActivity> activities)?  $default,) {final _that = this;
switch (_that) {
case _Opportunity() when $default != null:
return $default(_that.opportunityId,_that.customerId,_that.customerName,_that.ownerId,_that.ownerName,_that.stageId,_that.stageName,_that.title,_that.estimated,_that.expectedCloseDate,_that.status,_that.lostReason,_that.lostNote,_that.closedAt,_that.version,_that.createdAt,_that.activities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Opportunity implements Opportunity {
  const _Opportunity({required this.opportunityId, required this.customerId, this.customerName, required this.ownerId, this.ownerName, required this.stageId, this.stageName, required this.title, @MoneyJsonConverter() required this.estimated, this.expectedCloseDate, @JsonKey(unknownEnumValue: OpportunityStatus.open) required this.status, @JsonKey(unknownEnumValue: LostReason.other) this.lostReason, this.lostNote, this.closedAt, required this.version, required this.createdAt, final  List<OpportunityActivity> activities = const <OpportunityActivity>[]}): _activities = activities;
  factory _Opportunity.fromJson(Map<String, dynamic> json) => _$OpportunityFromJson(json);

@override final  String opportunityId;
@override final  String customerId;
@override final  String? customerName;
@override final  String ownerId;
@override final  String? ownerName;
@override final  String stageId;
@override final  String? stageName;
@override final  String title;
@override@MoneyJsonConverter() final  Money estimated;
@override final  DateTime? expectedCloseDate;
@override@JsonKey(unknownEnumValue: OpportunityStatus.open) final  OpportunityStatus status;
@override@JsonKey(unknownEnumValue: LostReason.other) final  LostReason? lostReason;
@override final  String? lostNote;
@override final  DateTime? closedAt;
@override final  int version;
@override final  DateTime createdAt;
 final  List<OpportunityActivity> _activities;
@override@JsonKey() List<OpportunityActivity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}


/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpportunityCopyWith<_Opportunity> get copyWith => __$OpportunityCopyWithImpl<_Opportunity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpportunityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Opportunity&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.stageName, stageName) || other.stageName == stageName)&&(identical(other.title, title) || other.title == title)&&(identical(other.estimated, estimated) || other.estimated == estimated)&&(identical(other.expectedCloseDate, expectedCloseDate) || other.expectedCloseDate == expectedCloseDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.lostReason, lostReason) || other.lostReason == lostReason)&&(identical(other.lostNote, lostNote) || other.lostNote == lostNote)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.version, version) || other.version == version)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._activities, _activities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,opportunityId,customerId,customerName,ownerId,ownerName,stageId,stageName,title,estimated,expectedCloseDate,status,lostReason,lostNote,closedAt,version,createdAt,const DeepCollectionEquality().hash(_activities));

@override
String toString() {
  return 'Opportunity(opportunityId: $opportunityId, customerId: $customerId, customerName: $customerName, ownerId: $ownerId, ownerName: $ownerName, stageId: $stageId, stageName: $stageName, title: $title, estimated: $estimated, expectedCloseDate: $expectedCloseDate, status: $status, lostReason: $lostReason, lostNote: $lostNote, closedAt: $closedAt, version: $version, createdAt: $createdAt, activities: $activities)';
}


}

/// @nodoc
abstract mixin class _$OpportunityCopyWith<$Res> implements $OpportunityCopyWith<$Res> {
  factory _$OpportunityCopyWith(_Opportunity value, $Res Function(_Opportunity) _then) = __$OpportunityCopyWithImpl;
@override @useResult
$Res call({
 String opportunityId, String customerId, String? customerName, String ownerId, String? ownerName, String stageId, String? stageName, String title,@MoneyJsonConverter() Money estimated, DateTime? expectedCloseDate,@JsonKey(unknownEnumValue: OpportunityStatus.open) OpportunityStatus status,@JsonKey(unknownEnumValue: LostReason.other) LostReason? lostReason, String? lostNote, DateTime? closedAt, int version, DateTime createdAt, List<OpportunityActivity> activities
});




}
/// @nodoc
class __$OpportunityCopyWithImpl<$Res>
    implements _$OpportunityCopyWith<$Res> {
  __$OpportunityCopyWithImpl(this._self, this._then);

  final _Opportunity _self;
  final $Res Function(_Opportunity) _then;

/// Create a copy of Opportunity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? opportunityId = null,Object? customerId = null,Object? customerName = freezed,Object? ownerId = null,Object? ownerName = freezed,Object? stageId = null,Object? stageName = freezed,Object? title = null,Object? estimated = null,Object? expectedCloseDate = freezed,Object? status = null,Object? lostReason = freezed,Object? lostNote = freezed,Object? closedAt = freezed,Object? version = null,Object? createdAt = null,Object? activities = null,}) {
  return _then(_Opportunity(
opportunityId: null == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,stageName: freezed == stageName ? _self.stageName : stageName // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,estimated: null == estimated ? _self.estimated : estimated // ignore: cast_nullable_to_non_nullable
as Money,expectedCloseDate: freezed == expectedCloseDate ? _self.expectedCloseDate : expectedCloseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OpportunityStatus,lostReason: freezed == lostReason ? _self.lostReason : lostReason // ignore: cast_nullable_to_non_nullable
as LostReason?,lostNote: freezed == lostNote ? _self.lostNote : lostNote // ignore: cast_nullable_to_non_nullable
as String?,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<OpportunityActivity>,
  ));
}


}

// dart format on
