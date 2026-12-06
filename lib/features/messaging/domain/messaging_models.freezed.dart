// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messaging_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageTemplate {

 String get templateId; String get name; String get body; int get version;
/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageTemplateCopyWith<MessageTemplate> get copyWith => _$MessageTemplateCopyWithImpl<MessageTemplate>(this as MessageTemplate, _$identity);

  /// Serializes this MessageTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageTemplate&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.name, name) || other.name == name)&&(identical(other.body, body) || other.body == body)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,templateId,name,body,version);

@override
String toString() {
  return 'MessageTemplate(templateId: $templateId, name: $name, body: $body, version: $version)';
}


}

/// @nodoc
abstract mixin class $MessageTemplateCopyWith<$Res>  {
  factory $MessageTemplateCopyWith(MessageTemplate value, $Res Function(MessageTemplate) _then) = _$MessageTemplateCopyWithImpl;
@useResult
$Res call({
 String templateId, String name, String body, int version
});




}
/// @nodoc
class _$MessageTemplateCopyWithImpl<$Res>
    implements $MessageTemplateCopyWith<$Res> {
  _$MessageTemplateCopyWithImpl(this._self, this._then);

  final MessageTemplate _self;
  final $Res Function(MessageTemplate) _then;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templateId = null,Object? name = null,Object? body = null,Object? version = null,}) {
  return _then(_self.copyWith(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageTemplate].
extension MessageTemplatePatterns on MessageTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageTemplate value)  $default,){
final _that = this;
switch (_that) {
case _MessageTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String templateId,  String name,  String body,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.templateId,_that.name,_that.body,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String templateId,  String name,  String body,  int version)  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate():
return $default(_that.templateId,_that.name,_that.body,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String templateId,  String name,  String body,  int version)?  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.templateId,_that.name,_that.body,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageTemplate implements MessageTemplate {
  const _MessageTemplate({required this.templateId, required this.name, required this.body, required this.version});
  factory _MessageTemplate.fromJson(Map<String, dynamic> json) => _$MessageTemplateFromJson(json);

@override final  String templateId;
@override final  String name;
@override final  String body;
@override final  int version;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageTemplateCopyWith<_MessageTemplate> get copyWith => __$MessageTemplateCopyWithImpl<_MessageTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageTemplate&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.name, name) || other.name == name)&&(identical(other.body, body) || other.body == body)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,templateId,name,body,version);

@override
String toString() {
  return 'MessageTemplate(templateId: $templateId, name: $name, body: $body, version: $version)';
}


}

/// @nodoc
abstract mixin class _$MessageTemplateCopyWith<$Res> implements $MessageTemplateCopyWith<$Res> {
  factory _$MessageTemplateCopyWith(_MessageTemplate value, $Res Function(_MessageTemplate) _then) = __$MessageTemplateCopyWithImpl;
@override @useResult
$Res call({
 String templateId, String name, String body, int version
});




}
/// @nodoc
class __$MessageTemplateCopyWithImpl<$Res>
    implements _$MessageTemplateCopyWith<$Res> {
  __$MessageTemplateCopyWithImpl(this._self, this._then);

  final _MessageTemplate _self;
  final $Res Function(_MessageTemplate) _then;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templateId = null,Object? name = null,Object? body = null,Object? version = null,}) {
  return _then(_MessageTemplate(
templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ContactLogEntry {

 String get logId; String get customerId; String? get opportunityId; String get channel; String? get templateId; String? get templateName; String get actorId; String? get actorName; DateTime get createdAt;
/// Create a copy of ContactLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactLogEntryCopyWith<ContactLogEntry> get copyWith => _$ContactLogEntryCopyWithImpl<ContactLogEntry>(this as ContactLogEntry, _$identity);

  /// Serializes this ContactLogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactLogEntry&&(identical(other.logId, logId) || other.logId == logId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,logId,customerId,opportunityId,channel,templateId,templateName,actorId,actorName,createdAt);

@override
String toString() {
  return 'ContactLogEntry(logId: $logId, customerId: $customerId, opportunityId: $opportunityId, channel: $channel, templateId: $templateId, templateName: $templateName, actorId: $actorId, actorName: $actorName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ContactLogEntryCopyWith<$Res>  {
  factory $ContactLogEntryCopyWith(ContactLogEntry value, $Res Function(ContactLogEntry) _then) = _$ContactLogEntryCopyWithImpl;
@useResult
$Res call({
 String logId, String customerId, String? opportunityId, String channel, String? templateId, String? templateName, String actorId, String? actorName, DateTime createdAt
});




}
/// @nodoc
class _$ContactLogEntryCopyWithImpl<$Res>
    implements $ContactLogEntryCopyWith<$Res> {
  _$ContactLogEntryCopyWithImpl(this._self, this._then);

  final ContactLogEntry _self;
  final $Res Function(ContactLogEntry) _then;

/// Create a copy of ContactLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? logId = null,Object? customerId = null,Object? opportunityId = freezed,Object? channel = null,Object? templateId = freezed,Object? templateName = freezed,Object? actorId = null,Object? actorName = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
logId: null == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,opportunityId: freezed == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String?,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,templateName: freezed == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String?,actorId: null == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactLogEntry].
extension ContactLogEntryPatterns on ContactLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _ContactLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ContactLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String logId,  String customerId,  String? opportunityId,  String channel,  String? templateId,  String? templateName,  String actorId,  String? actorName,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactLogEntry() when $default != null:
return $default(_that.logId,_that.customerId,_that.opportunityId,_that.channel,_that.templateId,_that.templateName,_that.actorId,_that.actorName,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String logId,  String customerId,  String? opportunityId,  String channel,  String? templateId,  String? templateName,  String actorId,  String? actorName,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ContactLogEntry():
return $default(_that.logId,_that.customerId,_that.opportunityId,_that.channel,_that.templateId,_that.templateName,_that.actorId,_that.actorName,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String logId,  String customerId,  String? opportunityId,  String channel,  String? templateId,  String? templateName,  String actorId,  String? actorName,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ContactLogEntry() when $default != null:
return $default(_that.logId,_that.customerId,_that.opportunityId,_that.channel,_that.templateId,_that.templateName,_that.actorId,_that.actorName,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactLogEntry implements ContactLogEntry {
  const _ContactLogEntry({required this.logId, required this.customerId, this.opportunityId, required this.channel, this.templateId, this.templateName, required this.actorId, this.actorName, required this.createdAt});
  factory _ContactLogEntry.fromJson(Map<String, dynamic> json) => _$ContactLogEntryFromJson(json);

@override final  String logId;
@override final  String customerId;
@override final  String? opportunityId;
@override final  String channel;
@override final  String? templateId;
@override final  String? templateName;
@override final  String actorId;
@override final  String? actorName;
@override final  DateTime createdAt;

/// Create a copy of ContactLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactLogEntryCopyWith<_ContactLogEntry> get copyWith => __$ContactLogEntryCopyWithImpl<_ContactLogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactLogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactLogEntry&&(identical(other.logId, logId) || other.logId == logId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.opportunityId, opportunityId) || other.opportunityId == opportunityId)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,logId,customerId,opportunityId,channel,templateId,templateName,actorId,actorName,createdAt);

@override
String toString() {
  return 'ContactLogEntry(logId: $logId, customerId: $customerId, opportunityId: $opportunityId, channel: $channel, templateId: $templateId, templateName: $templateName, actorId: $actorId, actorName: $actorName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ContactLogEntryCopyWith<$Res> implements $ContactLogEntryCopyWith<$Res> {
  factory _$ContactLogEntryCopyWith(_ContactLogEntry value, $Res Function(_ContactLogEntry) _then) = __$ContactLogEntryCopyWithImpl;
@override @useResult
$Res call({
 String logId, String customerId, String? opportunityId, String channel, String? templateId, String? templateName, String actorId, String? actorName, DateTime createdAt
});




}
/// @nodoc
class __$ContactLogEntryCopyWithImpl<$Res>
    implements _$ContactLogEntryCopyWith<$Res> {
  __$ContactLogEntryCopyWithImpl(this._self, this._then);

  final _ContactLogEntry _self;
  final $Res Function(_ContactLogEntry) _then;

/// Create a copy of ContactLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? logId = null,Object? customerId = null,Object? opportunityId = freezed,Object? channel = null,Object? templateId = freezed,Object? templateName = freezed,Object? actorId = null,Object? actorName = freezed,Object? createdAt = null,}) {
  return _then(_ContactLogEntry(
logId: null == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,opportunityId: freezed == opportunityId ? _self.opportunityId : opportunityId // ignore: cast_nullable_to_non_nullable
as String?,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,templateName: freezed == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String?,actorId: null == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
