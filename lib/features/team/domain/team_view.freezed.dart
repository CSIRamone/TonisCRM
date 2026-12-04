// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Seats {

 int get used; int get limit;
/// Create a copy of Seats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeatsCopyWith<Seats> get copyWith => _$SeatsCopyWithImpl<Seats>(this as Seats, _$identity);

  /// Serializes this Seats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Seats&&(identical(other.used, used) || other.used == used)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,used,limit);

@override
String toString() {
  return 'Seats(used: $used, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $SeatsCopyWith<$Res>  {
  factory $SeatsCopyWith(Seats value, $Res Function(Seats) _then) = _$SeatsCopyWithImpl;
@useResult
$Res call({
 int used, int limit
});




}
/// @nodoc
class _$SeatsCopyWithImpl<$Res>
    implements $SeatsCopyWith<$Res> {
  _$SeatsCopyWithImpl(this._self, this._then);

  final Seats _self;
  final $Res Function(Seats) _then;

/// Create a copy of Seats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? used = null,Object? limit = null,}) {
  return _then(_self.copyWith(
used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Seats].
extension SeatsPatterns on Seats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Seats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Seats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Seats value)  $default,){
final _that = this;
switch (_that) {
case _Seats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Seats value)?  $default,){
final _that = this;
switch (_that) {
case _Seats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int used,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Seats() when $default != null:
return $default(_that.used,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int used,  int limit)  $default,) {final _that = this;
switch (_that) {
case _Seats():
return $default(_that.used,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int used,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _Seats() when $default != null:
return $default(_that.used,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Seats extends Seats {
  const _Seats({required this.used, required this.limit}): super._();
  factory _Seats.fromJson(Map<String, dynamic> json) => _$SeatsFromJson(json);

@override final  int used;
@override final  int limit;

/// Create a copy of Seats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeatsCopyWith<_Seats> get copyWith => __$SeatsCopyWithImpl<_Seats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Seats&&(identical(other.used, used) || other.used == used)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,used,limit);

@override
String toString() {
  return 'Seats(used: $used, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$SeatsCopyWith<$Res> implements $SeatsCopyWith<$Res> {
  factory _$SeatsCopyWith(_Seats value, $Res Function(_Seats) _then) = __$SeatsCopyWithImpl;
@override @useResult
$Res call({
 int used, int limit
});




}
/// @nodoc
class __$SeatsCopyWithImpl<$Res>
    implements _$SeatsCopyWith<$Res> {
  __$SeatsCopyWithImpl(this._self, this._then);

  final _Seats _self;
  final $Res Function(_Seats) _then;

/// Create a copy of Seats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? used = null,Object? limit = null,}) {
  return _then(_Seats(
used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Member {

 String get memberId; String get email; String get displayName;// Papel desconhecido vira o de menor privilégio.
@JsonKey(unknownEnumValue: MemberRole.seller) MemberRole get role;
/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberCopyWith<Member> get copyWith => _$MemberCopyWithImpl<Member>(this as Member, _$identity);

  /// Serializes this Member to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Member&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,email,displayName,role);

@override
String toString() {
  return 'Member(memberId: $memberId, email: $email, displayName: $displayName, role: $role)';
}


}

/// @nodoc
abstract mixin class $MemberCopyWith<$Res>  {
  factory $MemberCopyWith(Member value, $Res Function(Member) _then) = _$MemberCopyWithImpl;
@useResult
$Res call({
 String memberId, String email, String displayName,@JsonKey(unknownEnumValue: MemberRole.seller) MemberRole role
});




}
/// @nodoc
class _$MemberCopyWithImpl<$Res>
    implements $MemberCopyWith<$Res> {
  _$MemberCopyWithImpl(this._self, this._then);

  final Member _self;
  final $Res Function(Member) _then;

/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? email = null,Object? displayName = null,Object? role = null,}) {
  return _then(_self.copyWith(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MemberRole,
  ));
}

}


/// Adds pattern-matching-related methods to [Member].
extension MemberPatterns on Member {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Member value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Member() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Member value)  $default,){
final _that = this;
switch (_that) {
case _Member():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Member value)?  $default,){
final _that = this;
switch (_that) {
case _Member() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String email,  String displayName, @JsonKey(unknownEnumValue: MemberRole.seller)  MemberRole role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Member() when $default != null:
return $default(_that.memberId,_that.email,_that.displayName,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String email,  String displayName, @JsonKey(unknownEnumValue: MemberRole.seller)  MemberRole role)  $default,) {final _that = this;
switch (_that) {
case _Member():
return $default(_that.memberId,_that.email,_that.displayName,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String email,  String displayName, @JsonKey(unknownEnumValue: MemberRole.seller)  MemberRole role)?  $default,) {final _that = this;
switch (_that) {
case _Member() when $default != null:
return $default(_that.memberId,_that.email,_that.displayName,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Member implements Member {
  const _Member({required this.memberId, required this.email, required this.displayName, @JsonKey(unknownEnumValue: MemberRole.seller) required this.role});
  factory _Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);

@override final  String memberId;
@override final  String email;
@override final  String displayName;
// Papel desconhecido vira o de menor privilégio.
@override@JsonKey(unknownEnumValue: MemberRole.seller) final  MemberRole role;

/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberCopyWith<_Member> get copyWith => __$MemberCopyWithImpl<_Member>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Member&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberId,email,displayName,role);

@override
String toString() {
  return 'Member(memberId: $memberId, email: $email, displayName: $displayName, role: $role)';
}


}

/// @nodoc
abstract mixin class _$MemberCopyWith<$Res> implements $MemberCopyWith<$Res> {
  factory _$MemberCopyWith(_Member value, $Res Function(_Member) _then) = __$MemberCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String email, String displayName,@JsonKey(unknownEnumValue: MemberRole.seller) MemberRole role
});




}
/// @nodoc
class __$MemberCopyWithImpl<$Res>
    implements _$MemberCopyWith<$Res> {
  __$MemberCopyWithImpl(this._self, this._then);

  final _Member _self;
  final $Res Function(_Member) _then;

/// Create a copy of Member
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? email = null,Object? displayName = null,Object? role = null,}) {
  return _then(_Member(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MemberRole,
  ));
}


}


/// @nodoc
mixin _$Invite {

 String get inviteId; String get email;@JsonKey(unknownEnumValue: MemberRole.seller) MemberRole get role; DateTime get expiresAt;
/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteCopyWith<Invite> get copyWith => _$InviteCopyWithImpl<Invite>(this as Invite, _$identity);

  /// Serializes this Invite to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Invite&&(identical(other.inviteId, inviteId) || other.inviteId == inviteId)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inviteId,email,role,expiresAt);

@override
String toString() {
  return 'Invite(inviteId: $inviteId, email: $email, role: $role, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $InviteCopyWith<$Res>  {
  factory $InviteCopyWith(Invite value, $Res Function(Invite) _then) = _$InviteCopyWithImpl;
@useResult
$Res call({
 String inviteId, String email,@JsonKey(unknownEnumValue: MemberRole.seller) MemberRole role, DateTime expiresAt
});




}
/// @nodoc
class _$InviteCopyWithImpl<$Res>
    implements $InviteCopyWith<$Res> {
  _$InviteCopyWithImpl(this._self, this._then);

  final Invite _self;
  final $Res Function(Invite) _then;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inviteId = null,Object? email = null,Object? role = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
inviteId: null == inviteId ? _self.inviteId : inviteId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MemberRole,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Invite].
extension InvitePatterns on Invite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Invite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Invite() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Invite value)  $default,){
final _that = this;
switch (_that) {
case _Invite():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Invite value)?  $default,){
final _that = this;
switch (_that) {
case _Invite() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inviteId,  String email, @JsonKey(unknownEnumValue: MemberRole.seller)  MemberRole role,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Invite() when $default != null:
return $default(_that.inviteId,_that.email,_that.role,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inviteId,  String email, @JsonKey(unknownEnumValue: MemberRole.seller)  MemberRole role,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _Invite():
return $default(_that.inviteId,_that.email,_that.role,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inviteId,  String email, @JsonKey(unknownEnumValue: MemberRole.seller)  MemberRole role,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _Invite() when $default != null:
return $default(_that.inviteId,_that.email,_that.role,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Invite implements Invite {
  const _Invite({required this.inviteId, required this.email, @JsonKey(unknownEnumValue: MemberRole.seller) required this.role, required this.expiresAt});
  factory _Invite.fromJson(Map<String, dynamic> json) => _$InviteFromJson(json);

@override final  String inviteId;
@override final  String email;
@override@JsonKey(unknownEnumValue: MemberRole.seller) final  MemberRole role;
@override final  DateTime expiresAt;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InviteCopyWith<_Invite> get copyWith => __$InviteCopyWithImpl<_Invite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InviteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Invite&&(identical(other.inviteId, inviteId) || other.inviteId == inviteId)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inviteId,email,role,expiresAt);

@override
String toString() {
  return 'Invite(inviteId: $inviteId, email: $email, role: $role, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$InviteCopyWith<$Res> implements $InviteCopyWith<$Res> {
  factory _$InviteCopyWith(_Invite value, $Res Function(_Invite) _then) = __$InviteCopyWithImpl;
@override @useResult
$Res call({
 String inviteId, String email,@JsonKey(unknownEnumValue: MemberRole.seller) MemberRole role, DateTime expiresAt
});




}
/// @nodoc
class __$InviteCopyWithImpl<$Res>
    implements _$InviteCopyWith<$Res> {
  __$InviteCopyWithImpl(this._self, this._then);

  final _Invite _self;
  final $Res Function(_Invite) _then;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inviteId = null,Object? email = null,Object? role = null,Object? expiresAt = null,}) {
  return _then(_Invite(
inviteId: null == inviteId ? _self.inviteId : inviteId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as MemberRole,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$TeamView {

 Seats get seats; List<Member> get members; List<Invite> get invites;
/// Create a copy of TeamView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamViewCopyWith<TeamView> get copyWith => _$TeamViewCopyWithImpl<TeamView>(this as TeamView, _$identity);

  /// Serializes this TeamView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamView&&(identical(other.seats, seats) || other.seats == seats)&&const DeepCollectionEquality().equals(other.members, members)&&const DeepCollectionEquality().equals(other.invites, invites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,seats,const DeepCollectionEquality().hash(members),const DeepCollectionEquality().hash(invites));

@override
String toString() {
  return 'TeamView(seats: $seats, members: $members, invites: $invites)';
}


}

/// @nodoc
abstract mixin class $TeamViewCopyWith<$Res>  {
  factory $TeamViewCopyWith(TeamView value, $Res Function(TeamView) _then) = _$TeamViewCopyWithImpl;
@useResult
$Res call({
 Seats seats, List<Member> members, List<Invite> invites
});


$SeatsCopyWith<$Res> get seats;

}
/// @nodoc
class _$TeamViewCopyWithImpl<$Res>
    implements $TeamViewCopyWith<$Res> {
  _$TeamViewCopyWithImpl(this._self, this._then);

  final TeamView _self;
  final $Res Function(TeamView) _then;

/// Create a copy of TeamView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seats = null,Object? members = null,Object? invites = null,}) {
  return _then(_self.copyWith(
seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as Seats,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<Member>,invites: null == invites ? _self.invites : invites // ignore: cast_nullable_to_non_nullable
as List<Invite>,
  ));
}
/// Create a copy of TeamView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeatsCopyWith<$Res> get seats {
  
  return $SeatsCopyWith<$Res>(_self.seats, (value) {
    return _then(_self.copyWith(seats: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamView].
extension TeamViewPatterns on TeamView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamView value)  $default,){
final _that = this;
switch (_that) {
case _TeamView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamView value)?  $default,){
final _that = this;
switch (_that) {
case _TeamView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Seats seats,  List<Member> members,  List<Invite> invites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamView() when $default != null:
return $default(_that.seats,_that.members,_that.invites);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Seats seats,  List<Member> members,  List<Invite> invites)  $default,) {final _that = this;
switch (_that) {
case _TeamView():
return $default(_that.seats,_that.members,_that.invites);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Seats seats,  List<Member> members,  List<Invite> invites)?  $default,) {final _that = this;
switch (_that) {
case _TeamView() when $default != null:
return $default(_that.seats,_that.members,_that.invites);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamView implements TeamView {
  const _TeamView({required this.seats, required final  List<Member> members, required final  List<Invite> invites}): _members = members,_invites = invites;
  factory _TeamView.fromJson(Map<String, dynamic> json) => _$TeamViewFromJson(json);

@override final  Seats seats;
 final  List<Member> _members;
@override List<Member> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

 final  List<Invite> _invites;
@override List<Invite> get invites {
  if (_invites is EqualUnmodifiableListView) return _invites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_invites);
}


/// Create a copy of TeamView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamViewCopyWith<_TeamView> get copyWith => __$TeamViewCopyWithImpl<_TeamView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamView&&(identical(other.seats, seats) || other.seats == seats)&&const DeepCollectionEquality().equals(other._members, _members)&&const DeepCollectionEquality().equals(other._invites, _invites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,seats,const DeepCollectionEquality().hash(_members),const DeepCollectionEquality().hash(_invites));

@override
String toString() {
  return 'TeamView(seats: $seats, members: $members, invites: $invites)';
}


}

/// @nodoc
abstract mixin class _$TeamViewCopyWith<$Res> implements $TeamViewCopyWith<$Res> {
  factory _$TeamViewCopyWith(_TeamView value, $Res Function(_TeamView) _then) = __$TeamViewCopyWithImpl;
@override @useResult
$Res call({
 Seats seats, List<Member> members, List<Invite> invites
});


@override $SeatsCopyWith<$Res> get seats;

}
/// @nodoc
class __$TeamViewCopyWithImpl<$Res>
    implements _$TeamViewCopyWith<$Res> {
  __$TeamViewCopyWithImpl(this._self, this._then);

  final _TeamView _self;
  final $Res Function(_TeamView) _then;

/// Create a copy of TeamView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seats = null,Object? members = null,Object? invites = null,}) {
  return _then(_TeamView(
seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as Seats,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<Member>,invites: null == invites ? _self._invites : invites // ignore: cast_nullable_to_non_nullable
as List<Invite>,
  ));
}

/// Create a copy of TeamView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeatsCopyWith<$Res> get seats {
  
  return $SeatsCopyWith<$Res>(_self.seats, (value) {
    return _then(_self.copyWith(seats: value));
  });
}
}

// dart format on
