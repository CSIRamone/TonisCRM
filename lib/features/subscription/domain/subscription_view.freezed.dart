// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
SubscriptionView _$SubscriptionViewFromJson(
  Map<String, dynamic> json
) {
        switch (json['view']) {
                  case 'admin':
          return AdminSubscriptionView.fromJson(
            json
          );
        
          default:
            return NeutralSubscriptionView.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$SubscriptionView {

@JsonKey(unknownEnumValue: AccessMode.none) AccessMode get accessMode; DateTime? get cutoffAt;
/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionViewCopyWith<SubscriptionView> get copyWith => _$SubscriptionViewCopyWithImpl<SubscriptionView>(this as SubscriptionView, _$identity);

  /// Serializes this SubscriptionView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionView&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.cutoffAt, cutoffAt) || other.cutoffAt == cutoffAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessMode,cutoffAt);

@override
String toString() {
  return 'SubscriptionView(accessMode: $accessMode, cutoffAt: $cutoffAt)';
}


}

/// @nodoc
abstract mixin class $SubscriptionViewCopyWith<$Res>  {
  factory $SubscriptionViewCopyWith(SubscriptionView value, $Res Function(SubscriptionView) _then) = _$SubscriptionViewCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: AccessMode.none) AccessMode accessMode, DateTime? cutoffAt
});




}
/// @nodoc
class _$SubscriptionViewCopyWithImpl<$Res>
    implements $SubscriptionViewCopyWith<$Res> {
  _$SubscriptionViewCopyWithImpl(this._self, this._then);

  final SubscriptionView _self;
  final $Res Function(SubscriptionView) _then;

/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessMode = null,Object? cutoffAt = freezed,}) {
  return _then(_self.copyWith(
accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as AccessMode,cutoffAt: freezed == cutoffAt ? _self.cutoffAt : cutoffAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionView].
extension SubscriptionViewPatterns on SubscriptionView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminSubscriptionView value)?  admin,TResult Function( NeutralSubscriptionView value)?  neutral,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminSubscriptionView() when admin != null:
return admin(_that);case NeutralSubscriptionView() when neutral != null:
return neutral(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminSubscriptionView value)  admin,required TResult Function( NeutralSubscriptionView value)  neutral,}){
final _that = this;
switch (_that) {
case AdminSubscriptionView():
return admin(_that);case NeutralSubscriptionView():
return neutral(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminSubscriptionView value)?  admin,TResult? Function( NeutralSubscriptionView value)?  neutral,}){
final _that = this;
switch (_that) {
case AdminSubscriptionView() when admin != null:
return admin(_that);case NeutralSubscriptionView() when neutral != null:
return neutral(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@JsonKey(unknownEnumValue: DisplayStatus.suspended)  DisplayStatus displayStatus, @JsonKey(unknownEnumValue: AccessMode.none)  AccessMode accessMode,  String planCode,  BillingCycle? cycle,  DateTime? trialEndsAt,  DateTime? currentPeriodStart,  DateTime? currentPeriodEnd,  DateTime? cutoffAt,  bool cancelAtPeriodEnd,  DateTime? canceledAt,  DateTime? purgeAfter, @MoneyJsonConverter()  Money? contractedPrice,  DateTime? contractedPriceEndsAt,  Seats seats)?  admin,TResult Function(@JsonKey(unknownEnumValue: AccessMode.none)  AccessMode accessMode,  bool attentionRequired,  DateTime? cutoffAt)?  neutral,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminSubscriptionView() when admin != null:
return admin(_that.displayStatus,_that.accessMode,_that.planCode,_that.cycle,_that.trialEndsAt,_that.currentPeriodStart,_that.currentPeriodEnd,_that.cutoffAt,_that.cancelAtPeriodEnd,_that.canceledAt,_that.purgeAfter,_that.contractedPrice,_that.contractedPriceEndsAt,_that.seats);case NeutralSubscriptionView() when neutral != null:
return neutral(_that.accessMode,_that.attentionRequired,_that.cutoffAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@JsonKey(unknownEnumValue: DisplayStatus.suspended)  DisplayStatus displayStatus, @JsonKey(unknownEnumValue: AccessMode.none)  AccessMode accessMode,  String planCode,  BillingCycle? cycle,  DateTime? trialEndsAt,  DateTime? currentPeriodStart,  DateTime? currentPeriodEnd,  DateTime? cutoffAt,  bool cancelAtPeriodEnd,  DateTime? canceledAt,  DateTime? purgeAfter, @MoneyJsonConverter()  Money? contractedPrice,  DateTime? contractedPriceEndsAt,  Seats seats)  admin,required TResult Function(@JsonKey(unknownEnumValue: AccessMode.none)  AccessMode accessMode,  bool attentionRequired,  DateTime? cutoffAt)  neutral,}) {final _that = this;
switch (_that) {
case AdminSubscriptionView():
return admin(_that.displayStatus,_that.accessMode,_that.planCode,_that.cycle,_that.trialEndsAt,_that.currentPeriodStart,_that.currentPeriodEnd,_that.cutoffAt,_that.cancelAtPeriodEnd,_that.canceledAt,_that.purgeAfter,_that.contractedPrice,_that.contractedPriceEndsAt,_that.seats);case NeutralSubscriptionView():
return neutral(_that.accessMode,_that.attentionRequired,_that.cutoffAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@JsonKey(unknownEnumValue: DisplayStatus.suspended)  DisplayStatus displayStatus, @JsonKey(unknownEnumValue: AccessMode.none)  AccessMode accessMode,  String planCode,  BillingCycle? cycle,  DateTime? trialEndsAt,  DateTime? currentPeriodStart,  DateTime? currentPeriodEnd,  DateTime? cutoffAt,  bool cancelAtPeriodEnd,  DateTime? canceledAt,  DateTime? purgeAfter, @MoneyJsonConverter()  Money? contractedPrice,  DateTime? contractedPriceEndsAt,  Seats seats)?  admin,TResult? Function(@JsonKey(unknownEnumValue: AccessMode.none)  AccessMode accessMode,  bool attentionRequired,  DateTime? cutoffAt)?  neutral,}) {final _that = this;
switch (_that) {
case AdminSubscriptionView() when admin != null:
return admin(_that.displayStatus,_that.accessMode,_that.planCode,_that.cycle,_that.trialEndsAt,_that.currentPeriodStart,_that.currentPeriodEnd,_that.cutoffAt,_that.cancelAtPeriodEnd,_that.canceledAt,_that.purgeAfter,_that.contractedPrice,_that.contractedPriceEndsAt,_that.seats);case NeutralSubscriptionView() when neutral != null:
return neutral(_that.accessMode,_that.attentionRequired,_that.cutoffAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class AdminSubscriptionView implements SubscriptionView {
  const AdminSubscriptionView({@JsonKey(unknownEnumValue: DisplayStatus.suspended) required this.displayStatus, @JsonKey(unknownEnumValue: AccessMode.none) required this.accessMode, required this.planCode, this.cycle, this.trialEndsAt, this.currentPeriodStart, this.currentPeriodEnd, this.cutoffAt, this.cancelAtPeriodEnd = false, this.canceledAt, this.purgeAfter, @MoneyJsonConverter() this.contractedPrice, this.contractedPriceEndsAt, required this.seats, final  String? $type}): $type = $type ?? 'admin';
  factory AdminSubscriptionView.fromJson(Map<String, dynamic> json) => _$AdminSubscriptionViewFromJson(json);

@JsonKey(unknownEnumValue: DisplayStatus.suspended) final  DisplayStatus displayStatus;
@override@JsonKey(unknownEnumValue: AccessMode.none) final  AccessMode accessMode;
 final  String planCode;
 final  BillingCycle? cycle;
 final  DateTime? trialEndsAt;
/// No futuro quando a renovação já foi paga antes do vencimento.
 final  DateTime? currentPeriodStart;
 final  DateTime? currentPeriodEnd;
@override final  DateTime? cutoffAt;
/// Cancelamento agendado para o fim do trial ou do período.
@JsonKey() final  bool cancelAtPeriodEnd;
 final  DateTime? canceledAt;
/// Cancelada: os dados são apagados nesta data (reativar antes).
 final  DateTime? purgeAfter;
/// Preço da versão contratada (grandfathering). Só aparece em UI de cobrança.
@MoneyJsonConverter() final  Money? contractedPrice;
/// Até quando vale o preço contratado depois de um reajuste (12 meses).
 final  DateTime? contractedPriceEndsAt;
 final  Seats seats;

@JsonKey(name: 'view')
final String $type;


/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminSubscriptionViewCopyWith<AdminSubscriptionView> get copyWith => _$AdminSubscriptionViewCopyWithImpl<AdminSubscriptionView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminSubscriptionViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminSubscriptionView&&(identical(other.displayStatus, displayStatus) || other.displayStatus == displayStatus)&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.trialEndsAt, trialEndsAt) || other.trialEndsAt == trialEndsAt)&&(identical(other.currentPeriodStart, currentPeriodStart) || other.currentPeriodStart == currentPeriodStart)&&(identical(other.currentPeriodEnd, currentPeriodEnd) || other.currentPeriodEnd == currentPeriodEnd)&&(identical(other.cutoffAt, cutoffAt) || other.cutoffAt == cutoffAt)&&(identical(other.cancelAtPeriodEnd, cancelAtPeriodEnd) || other.cancelAtPeriodEnd == cancelAtPeriodEnd)&&(identical(other.canceledAt, canceledAt) || other.canceledAt == canceledAt)&&(identical(other.purgeAfter, purgeAfter) || other.purgeAfter == purgeAfter)&&(identical(other.contractedPrice, contractedPrice) || other.contractedPrice == contractedPrice)&&(identical(other.contractedPriceEndsAt, contractedPriceEndsAt) || other.contractedPriceEndsAt == contractedPriceEndsAt)&&(identical(other.seats, seats) || other.seats == seats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,displayStatus,accessMode,planCode,cycle,trialEndsAt,currentPeriodStart,currentPeriodEnd,cutoffAt,cancelAtPeriodEnd,canceledAt,purgeAfter,contractedPrice,contractedPriceEndsAt,seats);

@override
String toString() {
  return 'SubscriptionView.admin(displayStatus: $displayStatus, accessMode: $accessMode, planCode: $planCode, cycle: $cycle, trialEndsAt: $trialEndsAt, currentPeriodStart: $currentPeriodStart, currentPeriodEnd: $currentPeriodEnd, cutoffAt: $cutoffAt, cancelAtPeriodEnd: $cancelAtPeriodEnd, canceledAt: $canceledAt, purgeAfter: $purgeAfter, contractedPrice: $contractedPrice, contractedPriceEndsAt: $contractedPriceEndsAt, seats: $seats)';
}


}

/// @nodoc
abstract mixin class $AdminSubscriptionViewCopyWith<$Res> implements $SubscriptionViewCopyWith<$Res> {
  factory $AdminSubscriptionViewCopyWith(AdminSubscriptionView value, $Res Function(AdminSubscriptionView) _then) = _$AdminSubscriptionViewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: DisplayStatus.suspended) DisplayStatus displayStatus,@JsonKey(unknownEnumValue: AccessMode.none) AccessMode accessMode, String planCode, BillingCycle? cycle, DateTime? trialEndsAt, DateTime? currentPeriodStart, DateTime? currentPeriodEnd, DateTime? cutoffAt, bool cancelAtPeriodEnd, DateTime? canceledAt, DateTime? purgeAfter,@MoneyJsonConverter() Money? contractedPrice, DateTime? contractedPriceEndsAt, Seats seats
});


$SeatsCopyWith<$Res> get seats;

}
/// @nodoc
class _$AdminSubscriptionViewCopyWithImpl<$Res>
    implements $AdminSubscriptionViewCopyWith<$Res> {
  _$AdminSubscriptionViewCopyWithImpl(this._self, this._then);

  final AdminSubscriptionView _self;
  final $Res Function(AdminSubscriptionView) _then;

/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? displayStatus = null,Object? accessMode = null,Object? planCode = null,Object? cycle = freezed,Object? trialEndsAt = freezed,Object? currentPeriodStart = freezed,Object? currentPeriodEnd = freezed,Object? cutoffAt = freezed,Object? cancelAtPeriodEnd = null,Object? canceledAt = freezed,Object? purgeAfter = freezed,Object? contractedPrice = freezed,Object? contractedPriceEndsAt = freezed,Object? seats = null,}) {
  return _then(AdminSubscriptionView(
displayStatus: null == displayStatus ? _self.displayStatus : displayStatus // ignore: cast_nullable_to_non_nullable
as DisplayStatus,accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as AccessMode,planCode: null == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as BillingCycle?,trialEndsAt: freezed == trialEndsAt ? _self.trialEndsAt : trialEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentPeriodStart: freezed == currentPeriodStart ? _self.currentPeriodStart : currentPeriodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,currentPeriodEnd: freezed == currentPeriodEnd ? _self.currentPeriodEnd : currentPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,cutoffAt: freezed == cutoffAt ? _self.cutoffAt : cutoffAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelAtPeriodEnd: null == cancelAtPeriodEnd ? _self.cancelAtPeriodEnd : cancelAtPeriodEnd // ignore: cast_nullable_to_non_nullable
as bool,canceledAt: freezed == canceledAt ? _self.canceledAt : canceledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,purgeAfter: freezed == purgeAfter ? _self.purgeAfter : purgeAfter // ignore: cast_nullable_to_non_nullable
as DateTime?,contractedPrice: freezed == contractedPrice ? _self.contractedPrice : contractedPrice // ignore: cast_nullable_to_non_nullable
as Money?,contractedPriceEndsAt: freezed == contractedPriceEndsAt ? _self.contractedPriceEndsAt : contractedPriceEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as Seats,
  ));
}

/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeatsCopyWith<$Res> get seats {
  
  return $SeatsCopyWith<$Res>(_self.seats, (value) {
    return _then(_self.copyWith(seats: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class NeutralSubscriptionView implements SubscriptionView {
  const NeutralSubscriptionView({@JsonKey(unknownEnumValue: AccessMode.none) required this.accessMode, this.attentionRequired = true, this.cutoffAt, final  String? $type}): $type = $type ?? 'neutral';
  factory NeutralSubscriptionView.fromJson(Map<String, dynamic> json) => _$NeutralSubscriptionViewFromJson(json);

@override@JsonKey(unknownEnumValue: AccessMode.none) final  AccessMode accessMode;
@JsonKey() final  bool attentionRequired;
@override final  DateTime? cutoffAt;

@JsonKey(name: 'view')
final String $type;


/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NeutralSubscriptionViewCopyWith<NeutralSubscriptionView> get copyWith => _$NeutralSubscriptionViewCopyWithImpl<NeutralSubscriptionView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NeutralSubscriptionViewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NeutralSubscriptionView&&(identical(other.accessMode, accessMode) || other.accessMode == accessMode)&&(identical(other.attentionRequired, attentionRequired) || other.attentionRequired == attentionRequired)&&(identical(other.cutoffAt, cutoffAt) || other.cutoffAt == cutoffAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessMode,attentionRequired,cutoffAt);

@override
String toString() {
  return 'SubscriptionView.neutral(accessMode: $accessMode, attentionRequired: $attentionRequired, cutoffAt: $cutoffAt)';
}


}

/// @nodoc
abstract mixin class $NeutralSubscriptionViewCopyWith<$Res> implements $SubscriptionViewCopyWith<$Res> {
  factory $NeutralSubscriptionViewCopyWith(NeutralSubscriptionView value, $Res Function(NeutralSubscriptionView) _then) = _$NeutralSubscriptionViewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: AccessMode.none) AccessMode accessMode, bool attentionRequired, DateTime? cutoffAt
});




}
/// @nodoc
class _$NeutralSubscriptionViewCopyWithImpl<$Res>
    implements $NeutralSubscriptionViewCopyWith<$Res> {
  _$NeutralSubscriptionViewCopyWithImpl(this._self, this._then);

  final NeutralSubscriptionView _self;
  final $Res Function(NeutralSubscriptionView) _then;

/// Create a copy of SubscriptionView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessMode = null,Object? attentionRequired = null,Object? cutoffAt = freezed,}) {
  return _then(NeutralSubscriptionView(
accessMode: null == accessMode ? _self.accessMode : accessMode // ignore: cast_nullable_to_non_nullable
as AccessMode,attentionRequired: null == attentionRequired ? _self.attentionRequired : attentionRequired // ignore: cast_nullable_to_non_nullable
as bool,cutoffAt: freezed == cutoffAt ? _self.cutoffAt : cutoffAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
