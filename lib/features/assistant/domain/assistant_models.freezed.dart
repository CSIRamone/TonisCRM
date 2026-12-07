// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assistant_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssistantPolicy {

 bool get enabled; bool get allowPlatform; bool get allowByok; bool get allowCopy; int get version;
/// Create a copy of AssistantPolicy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantPolicyCopyWith<AssistantPolicy> get copyWith => _$AssistantPolicyCopyWithImpl<AssistantPolicy>(this as AssistantPolicy, _$identity);

  /// Serializes this AssistantPolicy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantPolicy&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.allowPlatform, allowPlatform) || other.allowPlatform == allowPlatform)&&(identical(other.allowByok, allowByok) || other.allowByok == allowByok)&&(identical(other.allowCopy, allowCopy) || other.allowCopy == allowCopy)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,allowPlatform,allowByok,allowCopy,version);

@override
String toString() {
  return 'AssistantPolicy(enabled: $enabled, allowPlatform: $allowPlatform, allowByok: $allowByok, allowCopy: $allowCopy, version: $version)';
}


}

/// @nodoc
abstract mixin class $AssistantPolicyCopyWith<$Res>  {
  factory $AssistantPolicyCopyWith(AssistantPolicy value, $Res Function(AssistantPolicy) _then) = _$AssistantPolicyCopyWithImpl;
@useResult
$Res call({
 bool enabled, bool allowPlatform, bool allowByok, bool allowCopy, int version
});




}
/// @nodoc
class _$AssistantPolicyCopyWithImpl<$Res>
    implements $AssistantPolicyCopyWith<$Res> {
  _$AssistantPolicyCopyWithImpl(this._self, this._then);

  final AssistantPolicy _self;
  final $Res Function(AssistantPolicy) _then;

/// Create a copy of AssistantPolicy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? allowPlatform = null,Object? allowByok = null,Object? allowCopy = null,Object? version = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,allowPlatform: null == allowPlatform ? _self.allowPlatform : allowPlatform // ignore: cast_nullable_to_non_nullable
as bool,allowByok: null == allowByok ? _self.allowByok : allowByok // ignore: cast_nullable_to_non_nullable
as bool,allowCopy: null == allowCopy ? _self.allowCopy : allowCopy // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AssistantPolicy].
extension AssistantPolicyPatterns on AssistantPolicy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantPolicy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantPolicy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantPolicy value)  $default,){
final _that = this;
switch (_that) {
case _AssistantPolicy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantPolicy value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantPolicy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  bool allowPlatform,  bool allowByok,  bool allowCopy,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantPolicy() when $default != null:
return $default(_that.enabled,_that.allowPlatform,_that.allowByok,_that.allowCopy,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  bool allowPlatform,  bool allowByok,  bool allowCopy,  int version)  $default,) {final _that = this;
switch (_that) {
case _AssistantPolicy():
return $default(_that.enabled,_that.allowPlatform,_that.allowByok,_that.allowCopy,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  bool allowPlatform,  bool allowByok,  bool allowCopy,  int version)?  $default,) {final _that = this;
switch (_that) {
case _AssistantPolicy() when $default != null:
return $default(_that.enabled,_that.allowPlatform,_that.allowByok,_that.allowCopy,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssistantPolicy extends AssistantPolicy {
  const _AssistantPolicy({required this.enabled, required this.allowPlatform, required this.allowByok, required this.allowCopy, required this.version}): super._();
  factory _AssistantPolicy.fromJson(Map<String, dynamic> json) => _$AssistantPolicyFromJson(json);

@override final  bool enabled;
@override final  bool allowPlatform;
@override final  bool allowByok;
@override final  bool allowCopy;
@override final  int version;

/// Create a copy of AssistantPolicy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantPolicyCopyWith<_AssistantPolicy> get copyWith => __$AssistantPolicyCopyWithImpl<_AssistantPolicy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssistantPolicyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantPolicy&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.allowPlatform, allowPlatform) || other.allowPlatform == allowPlatform)&&(identical(other.allowByok, allowByok) || other.allowByok == allowByok)&&(identical(other.allowCopy, allowCopy) || other.allowCopy == allowCopy)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,allowPlatform,allowByok,allowCopy,version);

@override
String toString() {
  return 'AssistantPolicy(enabled: $enabled, allowPlatform: $allowPlatform, allowByok: $allowByok, allowCopy: $allowCopy, version: $version)';
}


}

/// @nodoc
abstract mixin class _$AssistantPolicyCopyWith<$Res> implements $AssistantPolicyCopyWith<$Res> {
  factory _$AssistantPolicyCopyWith(_AssistantPolicy value, $Res Function(_AssistantPolicy) _then) = __$AssistantPolicyCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, bool allowPlatform, bool allowByok, bool allowCopy, int version
});




}
/// @nodoc
class __$AssistantPolicyCopyWithImpl<$Res>
    implements _$AssistantPolicyCopyWith<$Res> {
  __$AssistantPolicyCopyWithImpl(this._self, this._then);

  final _AssistantPolicy _self;
  final $Res Function(_AssistantPolicy) _then;

/// Create a copy of AssistantPolicy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? allowPlatform = null,Object? allowByok = null,Object? allowCopy = null,Object? version = null,}) {
  return _then(_AssistantPolicy(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,allowPlatform: null == allowPlatform ? _self.allowPlatform : allowPlatform // ignore: cast_nullable_to_non_nullable
as bool,allowByok: null == allowByok ? _self.allowByok : allowByok // ignore: cast_nullable_to_non_nullable
as bool,allowCopy: null == allowCopy ? _self.allowCopy : allowCopy // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AssistantUsage {

 String get month; int get used; int get limit;
/// Create a copy of AssistantUsage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantUsageCopyWith<AssistantUsage> get copyWith => _$AssistantUsageCopyWithImpl<AssistantUsage>(this as AssistantUsage, _$identity);

  /// Serializes this AssistantUsage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantUsage&&(identical(other.month, month) || other.month == month)&&(identical(other.used, used) || other.used == used)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,used,limit);

@override
String toString() {
  return 'AssistantUsage(month: $month, used: $used, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $AssistantUsageCopyWith<$Res>  {
  factory $AssistantUsageCopyWith(AssistantUsage value, $Res Function(AssistantUsage) _then) = _$AssistantUsageCopyWithImpl;
@useResult
$Res call({
 String month, int used, int limit
});




}
/// @nodoc
class _$AssistantUsageCopyWithImpl<$Res>
    implements $AssistantUsageCopyWith<$Res> {
  _$AssistantUsageCopyWithImpl(this._self, this._then);

  final AssistantUsage _self;
  final $Res Function(AssistantUsage) _then;

/// Create a copy of AssistantUsage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? used = null,Object? limit = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AssistantUsage].
extension AssistantUsagePatterns on AssistantUsage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantUsage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantUsage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantUsage value)  $default,){
final _that = this;
switch (_that) {
case _AssistantUsage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantUsage value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantUsage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  int used,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantUsage() when $default != null:
return $default(_that.month,_that.used,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  int used,  int limit)  $default,) {final _that = this;
switch (_that) {
case _AssistantUsage():
return $default(_that.month,_that.used,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  int used,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _AssistantUsage() when $default != null:
return $default(_that.month,_that.used,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssistantUsage extends AssistantUsage {
  const _AssistantUsage({required this.month, required this.used, required this.limit}): super._();
  factory _AssistantUsage.fromJson(Map<String, dynamic> json) => _$AssistantUsageFromJson(json);

@override final  String month;
@override final  int used;
@override final  int limit;

/// Create a copy of AssistantUsage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantUsageCopyWith<_AssistantUsage> get copyWith => __$AssistantUsageCopyWithImpl<_AssistantUsage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssistantUsageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantUsage&&(identical(other.month, month) || other.month == month)&&(identical(other.used, used) || other.used == used)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,used,limit);

@override
String toString() {
  return 'AssistantUsage(month: $month, used: $used, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$AssistantUsageCopyWith<$Res> implements $AssistantUsageCopyWith<$Res> {
  factory _$AssistantUsageCopyWith(_AssistantUsage value, $Res Function(_AssistantUsage) _then) = __$AssistantUsageCopyWithImpl;
@override @useResult
$Res call({
 String month, int used, int limit
});




}
/// @nodoc
class __$AssistantUsageCopyWithImpl<$Res>
    implements _$AssistantUsageCopyWith<$Res> {
  __$AssistantUsageCopyWithImpl(this._self, this._then);

  final _AssistantUsage _self;
  final $Res Function(_AssistantUsage) _then;

/// Create a copy of AssistantUsage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? used = null,Object? limit = null,}) {
  return _then(_AssistantUsage(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AssistantSettings {

 AssistantPolicy get policy; bool get platformAvailable; List<String> get consents; AssistantUsage get usage; int get termsVersion; bool get canEdit;
/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantSettingsCopyWith<AssistantSettings> get copyWith => _$AssistantSettingsCopyWithImpl<AssistantSettings>(this as AssistantSettings, _$identity);

  /// Serializes this AssistantSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantSettings&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.platformAvailable, platformAvailable) || other.platformAvailable == platformAvailable)&&const DeepCollectionEquality().equals(other.consents, consents)&&(identical(other.usage, usage) || other.usage == usage)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion)&&(identical(other.canEdit, canEdit) || other.canEdit == canEdit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,policy,platformAvailable,const DeepCollectionEquality().hash(consents),usage,termsVersion,canEdit);

@override
String toString() {
  return 'AssistantSettings(policy: $policy, platformAvailable: $platformAvailable, consents: $consents, usage: $usage, termsVersion: $termsVersion, canEdit: $canEdit)';
}


}

/// @nodoc
abstract mixin class $AssistantSettingsCopyWith<$Res>  {
  factory $AssistantSettingsCopyWith(AssistantSettings value, $Res Function(AssistantSettings) _then) = _$AssistantSettingsCopyWithImpl;
@useResult
$Res call({
 AssistantPolicy policy, bool platformAvailable, List<String> consents, AssistantUsage usage, int termsVersion, bool canEdit
});


$AssistantPolicyCopyWith<$Res> get policy;$AssistantUsageCopyWith<$Res> get usage;

}
/// @nodoc
class _$AssistantSettingsCopyWithImpl<$Res>
    implements $AssistantSettingsCopyWith<$Res> {
  _$AssistantSettingsCopyWithImpl(this._self, this._then);

  final AssistantSettings _self;
  final $Res Function(AssistantSettings) _then;

/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? policy = null,Object? platformAvailable = null,Object? consents = null,Object? usage = null,Object? termsVersion = null,Object? canEdit = null,}) {
  return _then(_self.copyWith(
policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as AssistantPolicy,platformAvailable: null == platformAvailable ? _self.platformAvailable : platformAvailable // ignore: cast_nullable_to_non_nullable
as bool,consents: null == consents ? _self.consents : consents // ignore: cast_nullable_to_non_nullable
as List<String>,usage: null == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as AssistantUsage,termsVersion: null == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as int,canEdit: null == canEdit ? _self.canEdit : canEdit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantPolicyCopyWith<$Res> get policy {
  
  return $AssistantPolicyCopyWith<$Res>(_self.policy, (value) {
    return _then(_self.copyWith(policy: value));
  });
}/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantUsageCopyWith<$Res> get usage {
  
  return $AssistantUsageCopyWith<$Res>(_self.usage, (value) {
    return _then(_self.copyWith(usage: value));
  });
}
}


/// Adds pattern-matching-related methods to [AssistantSettings].
extension AssistantSettingsPatterns on AssistantSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantSettings value)  $default,){
final _that = this;
switch (_that) {
case _AssistantSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AssistantPolicy policy,  bool platformAvailable,  List<String> consents,  AssistantUsage usage,  int termsVersion,  bool canEdit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantSettings() when $default != null:
return $default(_that.policy,_that.platformAvailable,_that.consents,_that.usage,_that.termsVersion,_that.canEdit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AssistantPolicy policy,  bool platformAvailable,  List<String> consents,  AssistantUsage usage,  int termsVersion,  bool canEdit)  $default,) {final _that = this;
switch (_that) {
case _AssistantSettings():
return $default(_that.policy,_that.platformAvailable,_that.consents,_that.usage,_that.termsVersion,_that.canEdit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AssistantPolicy policy,  bool platformAvailable,  List<String> consents,  AssistantUsage usage,  int termsVersion,  bool canEdit)?  $default,) {final _that = this;
switch (_that) {
case _AssistantSettings() when $default != null:
return $default(_that.policy,_that.platformAvailable,_that.consents,_that.usage,_that.termsVersion,_that.canEdit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssistantSettings extends AssistantSettings {
  const _AssistantSettings({required this.policy, required this.platformAvailable, required final  List<String> consents, required this.usage, required this.termsVersion, required this.canEdit}): _consents = consents,super._();
  factory _AssistantSettings.fromJson(Map<String, dynamic> json) => _$AssistantSettingsFromJson(json);

@override final  AssistantPolicy policy;
@override final  bool platformAvailable;
 final  List<String> _consents;
@override List<String> get consents {
  if (_consents is EqualUnmodifiableListView) return _consents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_consents);
}

@override final  AssistantUsage usage;
@override final  int termsVersion;
@override final  bool canEdit;

/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantSettingsCopyWith<_AssistantSettings> get copyWith => __$AssistantSettingsCopyWithImpl<_AssistantSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssistantSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantSettings&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.platformAvailable, platformAvailable) || other.platformAvailable == platformAvailable)&&const DeepCollectionEquality().equals(other._consents, _consents)&&(identical(other.usage, usage) || other.usage == usage)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion)&&(identical(other.canEdit, canEdit) || other.canEdit == canEdit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,policy,platformAvailable,const DeepCollectionEquality().hash(_consents),usage,termsVersion,canEdit);

@override
String toString() {
  return 'AssistantSettings(policy: $policy, platformAvailable: $platformAvailable, consents: $consents, usage: $usage, termsVersion: $termsVersion, canEdit: $canEdit)';
}


}

/// @nodoc
abstract mixin class _$AssistantSettingsCopyWith<$Res> implements $AssistantSettingsCopyWith<$Res> {
  factory _$AssistantSettingsCopyWith(_AssistantSettings value, $Res Function(_AssistantSettings) _then) = __$AssistantSettingsCopyWithImpl;
@override @useResult
$Res call({
 AssistantPolicy policy, bool platformAvailable, List<String> consents, AssistantUsage usage, int termsVersion, bool canEdit
});


@override $AssistantPolicyCopyWith<$Res> get policy;@override $AssistantUsageCopyWith<$Res> get usage;

}
/// @nodoc
class __$AssistantSettingsCopyWithImpl<$Res>
    implements _$AssistantSettingsCopyWith<$Res> {
  __$AssistantSettingsCopyWithImpl(this._self, this._then);

  final _AssistantSettings _self;
  final $Res Function(_AssistantSettings) _then;

/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? policy = null,Object? platformAvailable = null,Object? consents = null,Object? usage = null,Object? termsVersion = null,Object? canEdit = null,}) {
  return _then(_AssistantSettings(
policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as AssistantPolicy,platformAvailable: null == platformAvailable ? _self.platformAvailable : platformAvailable // ignore: cast_nullable_to_non_nullable
as bool,consents: null == consents ? _self._consents : consents // ignore: cast_nullable_to_non_nullable
as List<String>,usage: null == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as AssistantUsage,termsVersion: null == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as int,canEdit: null == canEdit ? _self.canEdit : canEdit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantPolicyCopyWith<$Res> get policy {
  
  return $AssistantPolicyCopyWith<$Res>(_self.policy, (value) {
    return _then(_self.copyWith(policy: value));
  });
}/// Create a copy of AssistantSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssistantUsageCopyWith<$Res> get usage {
  
  return $AssistantUsageCopyWith<$Res>(_self.usage, (value) {
    return _then(_self.copyWith(usage: value));
  });
}
}


/// @nodoc
mixin _$AssistantContext {

 String get system; String get prompt; String get schema; int get termsVersion;
/// Create a copy of AssistantContext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssistantContextCopyWith<AssistantContext> get copyWith => _$AssistantContextCopyWithImpl<AssistantContext>(this as AssistantContext, _$identity);

  /// Serializes this AssistantContext to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantContext&&(identical(other.system, system) || other.system == system)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,system,prompt,schema,termsVersion);

@override
String toString() {
  return 'AssistantContext(system: $system, prompt: $prompt, schema: $schema, termsVersion: $termsVersion)';
}


}

/// @nodoc
abstract mixin class $AssistantContextCopyWith<$Res>  {
  factory $AssistantContextCopyWith(AssistantContext value, $Res Function(AssistantContext) _then) = _$AssistantContextCopyWithImpl;
@useResult
$Res call({
 String system, String prompt, String schema, int termsVersion
});




}
/// @nodoc
class _$AssistantContextCopyWithImpl<$Res>
    implements $AssistantContextCopyWith<$Res> {
  _$AssistantContextCopyWithImpl(this._self, this._then);

  final AssistantContext _self;
  final $Res Function(AssistantContext) _then;

/// Create a copy of AssistantContext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? system = null,Object? prompt = null,Object? schema = null,Object? termsVersion = null,}) {
  return _then(_self.copyWith(
system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,termsVersion: null == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AssistantContext].
extension AssistantContextPatterns on AssistantContext {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssistantContext value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssistantContext() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssistantContext value)  $default,){
final _that = this;
switch (_that) {
case _AssistantContext():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssistantContext value)?  $default,){
final _that = this;
switch (_that) {
case _AssistantContext() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String system,  String prompt,  String schema,  int termsVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssistantContext() when $default != null:
return $default(_that.system,_that.prompt,_that.schema,_that.termsVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String system,  String prompt,  String schema,  int termsVersion)  $default,) {final _that = this;
switch (_that) {
case _AssistantContext():
return $default(_that.system,_that.prompt,_that.schema,_that.termsVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String system,  String prompt,  String schema,  int termsVersion)?  $default,) {final _that = this;
switch (_that) {
case _AssistantContext() when $default != null:
return $default(_that.system,_that.prompt,_that.schema,_that.termsVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssistantContext implements AssistantContext {
  const _AssistantContext({required this.system, required this.prompt, required this.schema, required this.termsVersion});
  factory _AssistantContext.fromJson(Map<String, dynamic> json) => _$AssistantContextFromJson(json);

@override final  String system;
@override final  String prompt;
@override final  String schema;
@override final  int termsVersion;

/// Create a copy of AssistantContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssistantContextCopyWith<_AssistantContext> get copyWith => __$AssistantContextCopyWithImpl<_AssistantContext>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssistantContextToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssistantContext&&(identical(other.system, system) || other.system == system)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,system,prompt,schema,termsVersion);

@override
String toString() {
  return 'AssistantContext(system: $system, prompt: $prompt, schema: $schema, termsVersion: $termsVersion)';
}


}

/// @nodoc
abstract mixin class _$AssistantContextCopyWith<$Res> implements $AssistantContextCopyWith<$Res> {
  factory _$AssistantContextCopyWith(_AssistantContext value, $Res Function(_AssistantContext) _then) = __$AssistantContextCopyWithImpl;
@override @useResult
$Res call({
 String system, String prompt, String schema, int termsVersion
});




}
/// @nodoc
class __$AssistantContextCopyWithImpl<$Res>
    implements _$AssistantContextCopyWith<$Res> {
  __$AssistantContextCopyWithImpl(this._self, this._then);

  final _AssistantContext _self;
  final $Res Function(_AssistantContext) _then;

/// Create a copy of AssistantContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? system = null,Object? prompt = null,Object? schema = null,Object? termsVersion = null,}) {
  return _then(_AssistantContext(
system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,termsVersion: null == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
