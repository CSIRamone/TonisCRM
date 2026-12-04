// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientConfig {

 String get platform; String get minSupportedVersion; String? get latestVersion; bool get updateRequired; String? get updateUrl;@JsonKey(unknownEnumValue: BillingSurface.infoOnly) BillingSurface get billingSurface; DateTime get serverTime;
/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientConfigCopyWith<ClientConfig> get copyWith => _$ClientConfigCopyWithImpl<ClientConfig>(this as ClientConfig, _$identity);

  /// Serializes this ClientConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientConfig&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.minSupportedVersion, minSupportedVersion) || other.minSupportedVersion == minSupportedVersion)&&(identical(other.latestVersion, latestVersion) || other.latestVersion == latestVersion)&&(identical(other.updateRequired, updateRequired) || other.updateRequired == updateRequired)&&(identical(other.updateUrl, updateUrl) || other.updateUrl == updateUrl)&&(identical(other.billingSurface, billingSurface) || other.billingSurface == billingSurface)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,platform,minSupportedVersion,latestVersion,updateRequired,updateUrl,billingSurface,serverTime);

@override
String toString() {
  return 'ClientConfig(platform: $platform, minSupportedVersion: $minSupportedVersion, latestVersion: $latestVersion, updateRequired: $updateRequired, updateUrl: $updateUrl, billingSurface: $billingSurface, serverTime: $serverTime)';
}


}

/// @nodoc
abstract mixin class $ClientConfigCopyWith<$Res>  {
  factory $ClientConfigCopyWith(ClientConfig value, $Res Function(ClientConfig) _then) = _$ClientConfigCopyWithImpl;
@useResult
$Res call({
 String platform, String minSupportedVersion, String? latestVersion, bool updateRequired, String? updateUrl,@JsonKey(unknownEnumValue: BillingSurface.infoOnly) BillingSurface billingSurface, DateTime serverTime
});




}
/// @nodoc
class _$ClientConfigCopyWithImpl<$Res>
    implements $ClientConfigCopyWith<$Res> {
  _$ClientConfigCopyWithImpl(this._self, this._then);

  final ClientConfig _self;
  final $Res Function(ClientConfig) _then;

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,Object? minSupportedVersion = null,Object? latestVersion = freezed,Object? updateRequired = null,Object? updateUrl = freezed,Object? billingSurface = null,Object? serverTime = null,}) {
  return _then(_self.copyWith(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,minSupportedVersion: null == minSupportedVersion ? _self.minSupportedVersion : minSupportedVersion // ignore: cast_nullable_to_non_nullable
as String,latestVersion: freezed == latestVersion ? _self.latestVersion : latestVersion // ignore: cast_nullable_to_non_nullable
as String?,updateRequired: null == updateRequired ? _self.updateRequired : updateRequired // ignore: cast_nullable_to_non_nullable
as bool,updateUrl: freezed == updateUrl ? _self.updateUrl : updateUrl // ignore: cast_nullable_to_non_nullable
as String?,billingSurface: null == billingSurface ? _self.billingSurface : billingSurface // ignore: cast_nullable_to_non_nullable
as BillingSurface,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientConfig].
extension ClientConfigPatterns on ClientConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientConfig value)  $default,){
final _that = this;
switch (_that) {
case _ClientConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String platform,  String minSupportedVersion,  String? latestVersion,  bool updateRequired,  String? updateUrl, @JsonKey(unknownEnumValue: BillingSurface.infoOnly)  BillingSurface billingSurface,  DateTime serverTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
return $default(_that.platform,_that.minSupportedVersion,_that.latestVersion,_that.updateRequired,_that.updateUrl,_that.billingSurface,_that.serverTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String platform,  String minSupportedVersion,  String? latestVersion,  bool updateRequired,  String? updateUrl, @JsonKey(unknownEnumValue: BillingSurface.infoOnly)  BillingSurface billingSurface,  DateTime serverTime)  $default,) {final _that = this;
switch (_that) {
case _ClientConfig():
return $default(_that.platform,_that.minSupportedVersion,_that.latestVersion,_that.updateRequired,_that.updateUrl,_that.billingSurface,_that.serverTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String platform,  String minSupportedVersion,  String? latestVersion,  bool updateRequired,  String? updateUrl, @JsonKey(unknownEnumValue: BillingSurface.infoOnly)  BillingSurface billingSurface,  DateTime serverTime)?  $default,) {final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
return $default(_that.platform,_that.minSupportedVersion,_that.latestVersion,_that.updateRequired,_that.updateUrl,_that.billingSurface,_that.serverTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientConfig implements ClientConfig {
  const _ClientConfig({required this.platform, required this.minSupportedVersion, this.latestVersion, required this.updateRequired, this.updateUrl, @JsonKey(unknownEnumValue: BillingSurface.infoOnly) required this.billingSurface, required this.serverTime});
  factory _ClientConfig.fromJson(Map<String, dynamic> json) => _$ClientConfigFromJson(json);

@override final  String platform;
@override final  String minSupportedVersion;
@override final  String? latestVersion;
@override final  bool updateRequired;
@override final  String? updateUrl;
@override@JsonKey(unknownEnumValue: BillingSurface.infoOnly) final  BillingSurface billingSurface;
@override final  DateTime serverTime;

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientConfigCopyWith<_ClientConfig> get copyWith => __$ClientConfigCopyWithImpl<_ClientConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientConfig&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.minSupportedVersion, minSupportedVersion) || other.minSupportedVersion == minSupportedVersion)&&(identical(other.latestVersion, latestVersion) || other.latestVersion == latestVersion)&&(identical(other.updateRequired, updateRequired) || other.updateRequired == updateRequired)&&(identical(other.updateUrl, updateUrl) || other.updateUrl == updateUrl)&&(identical(other.billingSurface, billingSurface) || other.billingSurface == billingSurface)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,platform,minSupportedVersion,latestVersion,updateRequired,updateUrl,billingSurface,serverTime);

@override
String toString() {
  return 'ClientConfig(platform: $platform, minSupportedVersion: $minSupportedVersion, latestVersion: $latestVersion, updateRequired: $updateRequired, updateUrl: $updateUrl, billingSurface: $billingSurface, serverTime: $serverTime)';
}


}

/// @nodoc
abstract mixin class _$ClientConfigCopyWith<$Res> implements $ClientConfigCopyWith<$Res> {
  factory _$ClientConfigCopyWith(_ClientConfig value, $Res Function(_ClientConfig) _then) = __$ClientConfigCopyWithImpl;
@override @useResult
$Res call({
 String platform, String minSupportedVersion, String? latestVersion, bool updateRequired, String? updateUrl,@JsonKey(unknownEnumValue: BillingSurface.infoOnly) BillingSurface billingSurface, DateTime serverTime
});




}
/// @nodoc
class __$ClientConfigCopyWithImpl<$Res>
    implements _$ClientConfigCopyWith<$Res> {
  __$ClientConfigCopyWithImpl(this._self, this._then);

  final _ClientConfig _self;
  final $Res Function(_ClientConfig) _then;

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,Object? minSupportedVersion = null,Object? latestVersion = freezed,Object? updateRequired = null,Object? updateUrl = freezed,Object? billingSurface = null,Object? serverTime = null,}) {
  return _then(_ClientConfig(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,minSupportedVersion: null == minSupportedVersion ? _self.minSupportedVersion : minSupportedVersion // ignore: cast_nullable_to_non_nullable
as String,latestVersion: freezed == latestVersion ? _self.latestVersion : latestVersion // ignore: cast_nullable_to_non_nullable
as String?,updateRequired: null == updateRequired ? _self.updateRequired : updateRequired // ignore: cast_nullable_to_non_nullable
as bool,updateUrl: freezed == updateUrl ? _self.updateUrl : updateUrl // ignore: cast_nullable_to_non_nullable
as String?,billingSurface: null == billingSurface ? _self.billingSurface : billingSurface // ignore: cast_nullable_to_non_nullable
as BillingSurface,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
