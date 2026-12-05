// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerAddress {

 String? get postalCode; String? get street; String? get number; String? get complement; String? get district; String? get city; String? get state;
/// Create a copy of CustomerAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerAddressCopyWith<CustomerAddress> get copyWith => _$CustomerAddressCopyWithImpl<CustomerAddress>(this as CustomerAddress, _$identity);

  /// Serializes this CustomerAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerAddress&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.street, street) || other.street == street)&&(identical(other.number, number) || other.number == number)&&(identical(other.complement, complement) || other.complement == complement)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,postalCode,street,number,complement,district,city,state);

@override
String toString() {
  return 'CustomerAddress(postalCode: $postalCode, street: $street, number: $number, complement: $complement, district: $district, city: $city, state: $state)';
}


}

/// @nodoc
abstract mixin class $CustomerAddressCopyWith<$Res>  {
  factory $CustomerAddressCopyWith(CustomerAddress value, $Res Function(CustomerAddress) _then) = _$CustomerAddressCopyWithImpl;
@useResult
$Res call({
 String? postalCode, String? street, String? number, String? complement, String? district, String? city, String? state
});




}
/// @nodoc
class _$CustomerAddressCopyWithImpl<$Res>
    implements $CustomerAddressCopyWith<$Res> {
  _$CustomerAddressCopyWithImpl(this._self, this._then);

  final CustomerAddress _self;
  final $Res Function(CustomerAddress) _then;

/// Create a copy of CustomerAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postalCode = freezed,Object? street = freezed,Object? number = freezed,Object? complement = freezed,Object? district = freezed,Object? city = freezed,Object? state = freezed,}) {
  return _then(_self.copyWith(
postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerAddress].
extension CustomerAddressPatterns on CustomerAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerAddress value)  $default,){
final _that = this;
switch (_that) {
case _CustomerAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerAddress value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerAddress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? postalCode,  String? street,  String? number,  String? complement,  String? district,  String? city,  String? state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerAddress() when $default != null:
return $default(_that.postalCode,_that.street,_that.number,_that.complement,_that.district,_that.city,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? postalCode,  String? street,  String? number,  String? complement,  String? district,  String? city,  String? state)  $default,) {final _that = this;
switch (_that) {
case _CustomerAddress():
return $default(_that.postalCode,_that.street,_that.number,_that.complement,_that.district,_that.city,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? postalCode,  String? street,  String? number,  String? complement,  String? district,  String? city,  String? state)?  $default,) {final _that = this;
switch (_that) {
case _CustomerAddress() when $default != null:
return $default(_that.postalCode,_that.street,_that.number,_that.complement,_that.district,_that.city,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerAddress implements CustomerAddress {
  const _CustomerAddress({this.postalCode, this.street, this.number, this.complement, this.district, this.city, this.state});
  factory _CustomerAddress.fromJson(Map<String, dynamic> json) => _$CustomerAddressFromJson(json);

@override final  String? postalCode;
@override final  String? street;
@override final  String? number;
@override final  String? complement;
@override final  String? district;
@override final  String? city;
@override final  String? state;

/// Create a copy of CustomerAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerAddressCopyWith<_CustomerAddress> get copyWith => __$CustomerAddressCopyWithImpl<_CustomerAddress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerAddressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerAddress&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.street, street) || other.street == street)&&(identical(other.number, number) || other.number == number)&&(identical(other.complement, complement) || other.complement == complement)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,postalCode,street,number,complement,district,city,state);

@override
String toString() {
  return 'CustomerAddress(postalCode: $postalCode, street: $street, number: $number, complement: $complement, district: $district, city: $city, state: $state)';
}


}

/// @nodoc
abstract mixin class _$CustomerAddressCopyWith<$Res> implements $CustomerAddressCopyWith<$Res> {
  factory _$CustomerAddressCopyWith(_CustomerAddress value, $Res Function(_CustomerAddress) _then) = __$CustomerAddressCopyWithImpl;
@override @useResult
$Res call({
 String? postalCode, String? street, String? number, String? complement, String? district, String? city, String? state
});




}
/// @nodoc
class __$CustomerAddressCopyWithImpl<$Res>
    implements _$CustomerAddressCopyWith<$Res> {
  __$CustomerAddressCopyWithImpl(this._self, this._then);

  final _CustomerAddress _self;
  final $Res Function(_CustomerAddress) _then;

/// Create a copy of CustomerAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postalCode = freezed,Object? street = freezed,Object? number = freezed,Object? complement = freezed,Object? district = freezed,Object? city = freezed,Object? state = freezed,}) {
  return _then(_CustomerAddress(
postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CustomerContact {

 String get name; String? get role; String? get email; String? get phone;
/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerContactCopyWith<CustomerContact> get copyWith => _$CustomerContactCopyWithImpl<CustomerContact>(this as CustomerContact, _$identity);

  /// Serializes this CustomerContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerContact&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,role,email,phone);

@override
String toString() {
  return 'CustomerContact(name: $name, role: $role, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $CustomerContactCopyWith<$Res>  {
  factory $CustomerContactCopyWith(CustomerContact value, $Res Function(CustomerContact) _then) = _$CustomerContactCopyWithImpl;
@useResult
$Res call({
 String name, String? role, String? email, String? phone
});




}
/// @nodoc
class _$CustomerContactCopyWithImpl<$Res>
    implements $CustomerContactCopyWith<$Res> {
  _$CustomerContactCopyWithImpl(this._self, this._then);

  final CustomerContact _self;
  final $Res Function(CustomerContact) _then;

/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? role = freezed,Object? email = freezed,Object? phone = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerContact].
extension CustomerContactPatterns on CustomerContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerContact value)  $default,){
final _that = this;
switch (_that) {
case _CustomerContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerContact value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? role,  String? email,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
return $default(_that.name,_that.role,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? role,  String? email,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _CustomerContact():
return $default(_that.name,_that.role,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? role,  String? email,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
return $default(_that.name,_that.role,_that.email,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerContact implements CustomerContact {
  const _CustomerContact({required this.name, this.role, this.email, this.phone});
  factory _CustomerContact.fromJson(Map<String, dynamic> json) => _$CustomerContactFromJson(json);

@override final  String name;
@override final  String? role;
@override final  String? email;
@override final  String? phone;

/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerContactCopyWith<_CustomerContact> get copyWith => __$CustomerContactCopyWithImpl<_CustomerContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerContactToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerContact&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,role,email,phone);

@override
String toString() {
  return 'CustomerContact(name: $name, role: $role, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CustomerContactCopyWith<$Res> implements $CustomerContactCopyWith<$Res> {
  factory _$CustomerContactCopyWith(_CustomerContact value, $Res Function(_CustomerContact) _then) = __$CustomerContactCopyWithImpl;
@override @useResult
$Res call({
 String name, String? role, String? email, String? phone
});




}
/// @nodoc
class __$CustomerContactCopyWithImpl<$Res>
    implements _$CustomerContactCopyWith<$Res> {
  __$CustomerContactCopyWithImpl(this._self, this._then);

  final _CustomerContact _self;
  final $Res Function(_CustomerContact) _then;

/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? role = freezed,Object? email = freezed,Object? phone = freezed,}) {
  return _then(_CustomerContact(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Customer {

 String get customerId;@JsonKey(unknownEnumValue: CustomerKind.person) CustomerKind get kind; String get name; String? get tradeName; String? get document; String? get email; String? get phone; CustomerAddress get address; List<String> get tags; String? get notes; List<CustomerContact> get contacts; String get ownerId; int get version; DateTime get createdAt; DateTime get updatedAt; bool get archived; bool get anonymized;
/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerCopyWith<Customer> get copyWith => _$CustomerCopyWithImpl<Customer>(this as Customer, _$identity);

  /// Serializes this Customer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Customer&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.name, name) || other.name == name)&&(identical(other.tradeName, tradeName) || other.tradeName == tradeName)&&(identical(other.document, document) || other.document == document)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.contacts, contacts)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.version, version) || other.version == version)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.anonymized, anonymized) || other.anonymized == anonymized));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,kind,name,tradeName,document,email,phone,address,const DeepCollectionEquality().hash(tags),notes,const DeepCollectionEquality().hash(contacts),ownerId,version,createdAt,updatedAt,archived,anonymized);

@override
String toString() {
  return 'Customer(customerId: $customerId, kind: $kind, name: $name, tradeName: $tradeName, document: $document, email: $email, phone: $phone, address: $address, tags: $tags, notes: $notes, contacts: $contacts, ownerId: $ownerId, version: $version, createdAt: $createdAt, updatedAt: $updatedAt, archived: $archived, anonymized: $anonymized)';
}


}

/// @nodoc
abstract mixin class $CustomerCopyWith<$Res>  {
  factory $CustomerCopyWith(Customer value, $Res Function(Customer) _then) = _$CustomerCopyWithImpl;
@useResult
$Res call({
 String customerId,@JsonKey(unknownEnumValue: CustomerKind.person) CustomerKind kind, String name, String? tradeName, String? document, String? email, String? phone, CustomerAddress address, List<String> tags, String? notes, List<CustomerContact> contacts, String ownerId, int version, DateTime createdAt, DateTime updatedAt, bool archived, bool anonymized
});


$CustomerAddressCopyWith<$Res> get address;

}
/// @nodoc
class _$CustomerCopyWithImpl<$Res>
    implements $CustomerCopyWith<$Res> {
  _$CustomerCopyWithImpl(this._self, this._then);

  final Customer _self;
  final $Res Function(Customer) _then;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? kind = null,Object? name = null,Object? tradeName = freezed,Object? document = freezed,Object? email = freezed,Object? phone = freezed,Object? address = null,Object? tags = null,Object? notes = freezed,Object? contacts = null,Object? ownerId = null,Object? version = null,Object? createdAt = null,Object? updatedAt = null,Object? archived = null,Object? anonymized = null,}) {
  return _then(_self.copyWith(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CustomerKind,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tradeName: freezed == tradeName ? _self.tradeName : tradeName // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as CustomerAddress,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<CustomerContact>,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,anonymized: null == anonymized ? _self.anonymized : anonymized // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerAddressCopyWith<$Res> get address {
  
  return $CustomerAddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [Customer].
extension CustomerPatterns on Customer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Customer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Customer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Customer value)  $default,){
final _that = this;
switch (_that) {
case _Customer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Customer value)?  $default,){
final _that = this;
switch (_that) {
case _Customer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String customerId, @JsonKey(unknownEnumValue: CustomerKind.person)  CustomerKind kind,  String name,  String? tradeName,  String? document,  String? email,  String? phone,  CustomerAddress address,  List<String> tags,  String? notes,  List<CustomerContact> contacts,  String ownerId,  int version,  DateTime createdAt,  DateTime updatedAt,  bool archived,  bool anonymized)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Customer() when $default != null:
return $default(_that.customerId,_that.kind,_that.name,_that.tradeName,_that.document,_that.email,_that.phone,_that.address,_that.tags,_that.notes,_that.contacts,_that.ownerId,_that.version,_that.createdAt,_that.updatedAt,_that.archived,_that.anonymized);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String customerId, @JsonKey(unknownEnumValue: CustomerKind.person)  CustomerKind kind,  String name,  String? tradeName,  String? document,  String? email,  String? phone,  CustomerAddress address,  List<String> tags,  String? notes,  List<CustomerContact> contacts,  String ownerId,  int version,  DateTime createdAt,  DateTime updatedAt,  bool archived,  bool anonymized)  $default,) {final _that = this;
switch (_that) {
case _Customer():
return $default(_that.customerId,_that.kind,_that.name,_that.tradeName,_that.document,_that.email,_that.phone,_that.address,_that.tags,_that.notes,_that.contacts,_that.ownerId,_that.version,_that.createdAt,_that.updatedAt,_that.archived,_that.anonymized);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String customerId, @JsonKey(unknownEnumValue: CustomerKind.person)  CustomerKind kind,  String name,  String? tradeName,  String? document,  String? email,  String? phone,  CustomerAddress address,  List<String> tags,  String? notes,  List<CustomerContact> contacts,  String ownerId,  int version,  DateTime createdAt,  DateTime updatedAt,  bool archived,  bool anonymized)?  $default,) {final _that = this;
switch (_that) {
case _Customer() when $default != null:
return $default(_that.customerId,_that.kind,_that.name,_that.tradeName,_that.document,_that.email,_that.phone,_that.address,_that.tags,_that.notes,_that.contacts,_that.ownerId,_that.version,_that.createdAt,_that.updatedAt,_that.archived,_that.anonymized);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Customer implements Customer {
  const _Customer({required this.customerId, @JsonKey(unknownEnumValue: CustomerKind.person) required this.kind, required this.name, this.tradeName, this.document, this.email, this.phone, this.address = const CustomerAddress(), final  List<String> tags = const <String>[], this.notes, final  List<CustomerContact> contacts = const <CustomerContact>[], required this.ownerId, required this.version, required this.createdAt, required this.updatedAt, required this.archived, required this.anonymized}): _tags = tags,_contacts = contacts;
  factory _Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);

@override final  String customerId;
@override@JsonKey(unknownEnumValue: CustomerKind.person) final  CustomerKind kind;
@override final  String name;
@override final  String? tradeName;
@override final  String? document;
@override final  String? email;
@override final  String? phone;
@override@JsonKey() final  CustomerAddress address;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String? notes;
 final  List<CustomerContact> _contacts;
@override@JsonKey() List<CustomerContact> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

@override final  String ownerId;
@override final  int version;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool archived;
@override final  bool anonymized;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerCopyWith<_Customer> get copyWith => __$CustomerCopyWithImpl<_Customer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Customer&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.name, name) || other.name == name)&&(identical(other.tradeName, tradeName) || other.tradeName == tradeName)&&(identical(other.document, document) || other.document == document)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._contacts, _contacts)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.version, version) || other.version == version)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.anonymized, anonymized) || other.anonymized == anonymized));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,kind,name,tradeName,document,email,phone,address,const DeepCollectionEquality().hash(_tags),notes,const DeepCollectionEquality().hash(_contacts),ownerId,version,createdAt,updatedAt,archived,anonymized);

@override
String toString() {
  return 'Customer(customerId: $customerId, kind: $kind, name: $name, tradeName: $tradeName, document: $document, email: $email, phone: $phone, address: $address, tags: $tags, notes: $notes, contacts: $contacts, ownerId: $ownerId, version: $version, createdAt: $createdAt, updatedAt: $updatedAt, archived: $archived, anonymized: $anonymized)';
}


}

/// @nodoc
abstract mixin class _$CustomerCopyWith<$Res> implements $CustomerCopyWith<$Res> {
  factory _$CustomerCopyWith(_Customer value, $Res Function(_Customer) _then) = __$CustomerCopyWithImpl;
@override @useResult
$Res call({
 String customerId,@JsonKey(unknownEnumValue: CustomerKind.person) CustomerKind kind, String name, String? tradeName, String? document, String? email, String? phone, CustomerAddress address, List<String> tags, String? notes, List<CustomerContact> contacts, String ownerId, int version, DateTime createdAt, DateTime updatedAt, bool archived, bool anonymized
});


@override $CustomerAddressCopyWith<$Res> get address;

}
/// @nodoc
class __$CustomerCopyWithImpl<$Res>
    implements _$CustomerCopyWith<$Res> {
  __$CustomerCopyWithImpl(this._self, this._then);

  final _Customer _self;
  final $Res Function(_Customer) _then;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? kind = null,Object? name = null,Object? tradeName = freezed,Object? document = freezed,Object? email = freezed,Object? phone = freezed,Object? address = null,Object? tags = null,Object? notes = freezed,Object? contacts = null,Object? ownerId = null,Object? version = null,Object? createdAt = null,Object? updatedAt = null,Object? archived = null,Object? anonymized = null,}) {
  return _then(_Customer(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CustomerKind,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tradeName: freezed == tradeName ? _self.tradeName : tradeName // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as CustomerAddress,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<CustomerContact>,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,anonymized: null == anonymized ? _self.anonymized : anonymized // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerAddressCopyWith<$Res> get address {
  
  return $CustomerAddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// @nodoc
mixin _$CustomerSummary {

 String get customerId;@JsonKey(unknownEnumValue: CustomerKind.person) CustomerKind get kind; String get name; String? get tradeName; String? get document; String? get phone; String? get city; String? get state; List<String> get tags; String get ownerId; bool get archived;
/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerSummaryCopyWith<CustomerSummary> get copyWith => _$CustomerSummaryCopyWithImpl<CustomerSummary>(this as CustomerSummary, _$identity);

  /// Serializes this CustomerSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerSummary&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.name, name) || other.name == name)&&(identical(other.tradeName, tradeName) || other.tradeName == tradeName)&&(identical(other.document, document) || other.document == document)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,kind,name,tradeName,document,phone,city,state,const DeepCollectionEquality().hash(tags),ownerId,archived);

@override
String toString() {
  return 'CustomerSummary(customerId: $customerId, kind: $kind, name: $name, tradeName: $tradeName, document: $document, phone: $phone, city: $city, state: $state, tags: $tags, ownerId: $ownerId, archived: $archived)';
}


}

/// @nodoc
abstract mixin class $CustomerSummaryCopyWith<$Res>  {
  factory $CustomerSummaryCopyWith(CustomerSummary value, $Res Function(CustomerSummary) _then) = _$CustomerSummaryCopyWithImpl;
@useResult
$Res call({
 String customerId,@JsonKey(unknownEnumValue: CustomerKind.person) CustomerKind kind, String name, String? tradeName, String? document, String? phone, String? city, String? state, List<String> tags, String ownerId, bool archived
});




}
/// @nodoc
class _$CustomerSummaryCopyWithImpl<$Res>
    implements $CustomerSummaryCopyWith<$Res> {
  _$CustomerSummaryCopyWithImpl(this._self, this._then);

  final CustomerSummary _self;
  final $Res Function(CustomerSummary) _then;

/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? kind = null,Object? name = null,Object? tradeName = freezed,Object? document = freezed,Object? phone = freezed,Object? city = freezed,Object? state = freezed,Object? tags = null,Object? ownerId = null,Object? archived = null,}) {
  return _then(_self.copyWith(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CustomerKind,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tradeName: freezed == tradeName ? _self.tradeName : tradeName // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerSummary].
extension CustomerSummaryPatterns on CustomerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerSummary value)  $default,){
final _that = this;
switch (_that) {
case _CustomerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String customerId, @JsonKey(unknownEnumValue: CustomerKind.person)  CustomerKind kind,  String name,  String? tradeName,  String? document,  String? phone,  String? city,  String? state,  List<String> tags,  String ownerId,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
return $default(_that.customerId,_that.kind,_that.name,_that.tradeName,_that.document,_that.phone,_that.city,_that.state,_that.tags,_that.ownerId,_that.archived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String customerId, @JsonKey(unknownEnumValue: CustomerKind.person)  CustomerKind kind,  String name,  String? tradeName,  String? document,  String? phone,  String? city,  String? state,  List<String> tags,  String ownerId,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _CustomerSummary():
return $default(_that.customerId,_that.kind,_that.name,_that.tradeName,_that.document,_that.phone,_that.city,_that.state,_that.tags,_that.ownerId,_that.archived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String customerId, @JsonKey(unknownEnumValue: CustomerKind.person)  CustomerKind kind,  String name,  String? tradeName,  String? document,  String? phone,  String? city,  String? state,  List<String> tags,  String ownerId,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _CustomerSummary() when $default != null:
return $default(_that.customerId,_that.kind,_that.name,_that.tradeName,_that.document,_that.phone,_that.city,_that.state,_that.tags,_that.ownerId,_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerSummary implements CustomerSummary {
  const _CustomerSummary({required this.customerId, @JsonKey(unknownEnumValue: CustomerKind.person) required this.kind, required this.name, this.tradeName, this.document, this.phone, this.city, this.state, final  List<String> tags = const <String>[], required this.ownerId, required this.archived}): _tags = tags;
  factory _CustomerSummary.fromJson(Map<String, dynamic> json) => _$CustomerSummaryFromJson(json);

@override final  String customerId;
@override@JsonKey(unknownEnumValue: CustomerKind.person) final  CustomerKind kind;
@override final  String name;
@override final  String? tradeName;
@override final  String? document;
@override final  String? phone;
@override final  String? city;
@override final  String? state;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String ownerId;
@override final  bool archived;

/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerSummaryCopyWith<_CustomerSummary> get copyWith => __$CustomerSummaryCopyWithImpl<_CustomerSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerSummary&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.name, name) || other.name == name)&&(identical(other.tradeName, tradeName) || other.tradeName == tradeName)&&(identical(other.document, document) || other.document == document)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,customerId,kind,name,tradeName,document,phone,city,state,const DeepCollectionEquality().hash(_tags),ownerId,archived);

@override
String toString() {
  return 'CustomerSummary(customerId: $customerId, kind: $kind, name: $name, tradeName: $tradeName, document: $document, phone: $phone, city: $city, state: $state, tags: $tags, ownerId: $ownerId, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$CustomerSummaryCopyWith<$Res> implements $CustomerSummaryCopyWith<$Res> {
  factory _$CustomerSummaryCopyWith(_CustomerSummary value, $Res Function(_CustomerSummary) _then) = __$CustomerSummaryCopyWithImpl;
@override @useResult
$Res call({
 String customerId,@JsonKey(unknownEnumValue: CustomerKind.person) CustomerKind kind, String name, String? tradeName, String? document, String? phone, String? city, String? state, List<String> tags, String ownerId, bool archived
});




}
/// @nodoc
class __$CustomerSummaryCopyWithImpl<$Res>
    implements _$CustomerSummaryCopyWith<$Res> {
  __$CustomerSummaryCopyWithImpl(this._self, this._then);

  final _CustomerSummary _self;
  final $Res Function(_CustomerSummary) _then;

/// Create a copy of CustomerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? kind = null,Object? name = null,Object? tradeName = freezed,Object? document = freezed,Object? phone = freezed,Object? city = freezed,Object? state = freezed,Object? tags = null,Object? ownerId = null,Object? archived = null,}) {
  return _then(_CustomerSummary(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CustomerKind,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tradeName: freezed == tradeName ? _self.tradeName : tradeName // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
