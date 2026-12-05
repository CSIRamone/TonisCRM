// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'commission_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrgSettings {

 int get version;@JsonKey(unknownEnumValue: Segment.both) Segment get segment;@JsonKey(unknownEnumValue: CommissionBase.gross) CommissionBase get commissionBase; int get defaultCommissionBps; bool get goalsEnabled; DateTime? get updatedAt;
/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgSettingsCopyWith<OrgSettings> get copyWith => _$OrgSettingsCopyWithImpl<OrgSettings>(this as OrgSettings, _$identity);

  /// Serializes this OrgSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgSettings&&(identical(other.version, version) || other.version == version)&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.commissionBase, commissionBase) || other.commissionBase == commissionBase)&&(identical(other.defaultCommissionBps, defaultCommissionBps) || other.defaultCommissionBps == defaultCommissionBps)&&(identical(other.goalsEnabled, goalsEnabled) || other.goalsEnabled == goalsEnabled)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,segment,commissionBase,defaultCommissionBps,goalsEnabled,updatedAt);

@override
String toString() {
  return 'OrgSettings(version: $version, segment: $segment, commissionBase: $commissionBase, defaultCommissionBps: $defaultCommissionBps, goalsEnabled: $goalsEnabled, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $OrgSettingsCopyWith<$Res>  {
  factory $OrgSettingsCopyWith(OrgSettings value, $Res Function(OrgSettings) _then) = _$OrgSettingsCopyWithImpl;
@useResult
$Res call({
 int version,@JsonKey(unknownEnumValue: Segment.both) Segment segment,@JsonKey(unknownEnumValue: CommissionBase.gross) CommissionBase commissionBase, int defaultCommissionBps, bool goalsEnabled, DateTime? updatedAt
});




}
/// @nodoc
class _$OrgSettingsCopyWithImpl<$Res>
    implements $OrgSettingsCopyWith<$Res> {
  _$OrgSettingsCopyWithImpl(this._self, this._then);

  final OrgSettings _self;
  final $Res Function(OrgSettings) _then;

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? segment = null,Object? commissionBase = null,Object? defaultCommissionBps = null,Object? goalsEnabled = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,segment: null == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as Segment,commissionBase: null == commissionBase ? _self.commissionBase : commissionBase // ignore: cast_nullable_to_non_nullable
as CommissionBase,defaultCommissionBps: null == defaultCommissionBps ? _self.defaultCommissionBps : defaultCommissionBps // ignore: cast_nullable_to_non_nullable
as int,goalsEnabled: null == goalsEnabled ? _self.goalsEnabled : goalsEnabled // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgSettings].
extension OrgSettingsPatterns on OrgSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgSettings value)  $default,){
final _that = this;
switch (_that) {
case _OrgSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgSettings value)?  $default,){
final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version, @JsonKey(unknownEnumValue: Segment.both)  Segment segment, @JsonKey(unknownEnumValue: CommissionBase.gross)  CommissionBase commissionBase,  int defaultCommissionBps,  bool goalsEnabled,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
return $default(_that.version,_that.segment,_that.commissionBase,_that.defaultCommissionBps,_that.goalsEnabled,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version, @JsonKey(unknownEnumValue: Segment.both)  Segment segment, @JsonKey(unknownEnumValue: CommissionBase.gross)  CommissionBase commissionBase,  int defaultCommissionBps,  bool goalsEnabled,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _OrgSettings():
return $default(_that.version,_that.segment,_that.commissionBase,_that.defaultCommissionBps,_that.goalsEnabled,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version, @JsonKey(unknownEnumValue: Segment.both)  Segment segment, @JsonKey(unknownEnumValue: CommissionBase.gross)  CommissionBase commissionBase,  int defaultCommissionBps,  bool goalsEnabled,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
return $default(_that.version,_that.segment,_that.commissionBase,_that.defaultCommissionBps,_that.goalsEnabled,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgSettings implements OrgSettings {
  const _OrgSettings({required this.version, @JsonKey(unknownEnumValue: Segment.both) required this.segment, @JsonKey(unknownEnumValue: CommissionBase.gross) required this.commissionBase, required this.defaultCommissionBps, required this.goalsEnabled, this.updatedAt});
  factory _OrgSettings.fromJson(Map<String, dynamic> json) => _$OrgSettingsFromJson(json);

@override final  int version;
@override@JsonKey(unknownEnumValue: Segment.both) final  Segment segment;
@override@JsonKey(unknownEnumValue: CommissionBase.gross) final  CommissionBase commissionBase;
@override final  int defaultCommissionBps;
@override final  bool goalsEnabled;
@override final  DateTime? updatedAt;

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgSettingsCopyWith<_OrgSettings> get copyWith => __$OrgSettingsCopyWithImpl<_OrgSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgSettings&&(identical(other.version, version) || other.version == version)&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.commissionBase, commissionBase) || other.commissionBase == commissionBase)&&(identical(other.defaultCommissionBps, defaultCommissionBps) || other.defaultCommissionBps == defaultCommissionBps)&&(identical(other.goalsEnabled, goalsEnabled) || other.goalsEnabled == goalsEnabled)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,segment,commissionBase,defaultCommissionBps,goalsEnabled,updatedAt);

@override
String toString() {
  return 'OrgSettings(version: $version, segment: $segment, commissionBase: $commissionBase, defaultCommissionBps: $defaultCommissionBps, goalsEnabled: $goalsEnabled, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OrgSettingsCopyWith<$Res> implements $OrgSettingsCopyWith<$Res> {
  factory _$OrgSettingsCopyWith(_OrgSettings value, $Res Function(_OrgSettings) _then) = __$OrgSettingsCopyWithImpl;
@override @useResult
$Res call({
 int version,@JsonKey(unknownEnumValue: Segment.both) Segment segment,@JsonKey(unknownEnumValue: CommissionBase.gross) CommissionBase commissionBase, int defaultCommissionBps, bool goalsEnabled, DateTime? updatedAt
});




}
/// @nodoc
class __$OrgSettingsCopyWithImpl<$Res>
    implements _$OrgSettingsCopyWith<$Res> {
  __$OrgSettingsCopyWithImpl(this._self, this._then);

  final _OrgSettings _self;
  final $Res Function(_OrgSettings) _then;

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? segment = null,Object? commissionBase = null,Object? defaultCommissionBps = null,Object? goalsEnabled = null,Object? updatedAt = freezed,}) {
  return _then(_OrgSettings(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,segment: null == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as Segment,commissionBase: null == commissionBase ? _self.commissionBase : commissionBase // ignore: cast_nullable_to_non_nullable
as CommissionBase,defaultCommissionBps: null == defaultCommissionBps ? _self.defaultCommissionBps : defaultCommissionBps // ignore: cast_nullable_to_non_nullable
as int,goalsEnabled: null == goalsEnabled ? _self.goalsEnabled : goalsEnabled // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CommissionRule {

 RuleScope get scope; String get targetId; int get rateBps; DateTime get since;
/// Create a copy of CommissionRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommissionRuleCopyWith<CommissionRule> get copyWith => _$CommissionRuleCopyWithImpl<CommissionRule>(this as CommissionRule, _$identity);

  /// Serializes this CommissionRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommissionRule&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.rateBps, rateBps) || other.rateBps == rateBps)&&(identical(other.since, since) || other.since == since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scope,targetId,rateBps,since);

@override
String toString() {
  return 'CommissionRule(scope: $scope, targetId: $targetId, rateBps: $rateBps, since: $since)';
}


}

/// @nodoc
abstract mixin class $CommissionRuleCopyWith<$Res>  {
  factory $CommissionRuleCopyWith(CommissionRule value, $Res Function(CommissionRule) _then) = _$CommissionRuleCopyWithImpl;
@useResult
$Res call({
 RuleScope scope, String targetId, int rateBps, DateTime since
});




}
/// @nodoc
class _$CommissionRuleCopyWithImpl<$Res>
    implements $CommissionRuleCopyWith<$Res> {
  _$CommissionRuleCopyWithImpl(this._self, this._then);

  final CommissionRule _self;
  final $Res Function(CommissionRule) _then;

/// Create a copy of CommissionRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? targetId = null,Object? rateBps = null,Object? since = null,}) {
  return _then(_self.copyWith(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RuleScope,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,rateBps: null == rateBps ? _self.rateBps : rateBps // ignore: cast_nullable_to_non_nullable
as int,since: null == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CommissionRule].
extension CommissionRulePatterns on CommissionRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommissionRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommissionRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommissionRule value)  $default,){
final _that = this;
switch (_that) {
case _CommissionRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommissionRule value)?  $default,){
final _that = this;
switch (_that) {
case _CommissionRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RuleScope scope,  String targetId,  int rateBps,  DateTime since)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommissionRule() when $default != null:
return $default(_that.scope,_that.targetId,_that.rateBps,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RuleScope scope,  String targetId,  int rateBps,  DateTime since)  $default,) {final _that = this;
switch (_that) {
case _CommissionRule():
return $default(_that.scope,_that.targetId,_that.rateBps,_that.since);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RuleScope scope,  String targetId,  int rateBps,  DateTime since)?  $default,) {final _that = this;
switch (_that) {
case _CommissionRule() when $default != null:
return $default(_that.scope,_that.targetId,_that.rateBps,_that.since);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommissionRule implements CommissionRule {
  const _CommissionRule({required this.scope, required this.targetId, required this.rateBps, required this.since});
  factory _CommissionRule.fromJson(Map<String, dynamic> json) => _$CommissionRuleFromJson(json);

@override final  RuleScope scope;
@override final  String targetId;
@override final  int rateBps;
@override final  DateTime since;

/// Create a copy of CommissionRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommissionRuleCopyWith<_CommissionRule> get copyWith => __$CommissionRuleCopyWithImpl<_CommissionRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommissionRuleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommissionRule&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.rateBps, rateBps) || other.rateBps == rateBps)&&(identical(other.since, since) || other.since == since));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scope,targetId,rateBps,since);

@override
String toString() {
  return 'CommissionRule(scope: $scope, targetId: $targetId, rateBps: $rateBps, since: $since)';
}


}

/// @nodoc
abstract mixin class _$CommissionRuleCopyWith<$Res> implements $CommissionRuleCopyWith<$Res> {
  factory _$CommissionRuleCopyWith(_CommissionRule value, $Res Function(_CommissionRule) _then) = __$CommissionRuleCopyWithImpl;
@override @useResult
$Res call({
 RuleScope scope, String targetId, int rateBps, DateTime since
});




}
/// @nodoc
class __$CommissionRuleCopyWithImpl<$Res>
    implements _$CommissionRuleCopyWith<$Res> {
  __$CommissionRuleCopyWithImpl(this._self, this._then);

  final _CommissionRule _self;
  final $Res Function(_CommissionRule) _then;

/// Create a copy of CommissionRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? targetId = null,Object? rateBps = null,Object? since = null,}) {
  return _then(_CommissionRule(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RuleScope,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,rateBps: null == rateBps ? _self.rateBps : rateBps // ignore: cast_nullable_to_non_nullable
as int,since: null == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CommissionEntry {

 String get commissionId; String get saleId; String get sellerId; String? get customerId; DateTime get closedAt;@MoneyJsonConverter() Money get itemsGross;@MoneyJsonConverter() Money get discount;@MoneyJsonConverter() Money get freight;@MoneyJsonConverter() Money get taxes;@JsonKey(unknownEnumValue: CommissionBase.gross) CommissionBase get commissionBase;@MoneyJsonConverter() Money get base;@JsonKey(unknownEnumValue: RuleSource.standard) RuleSource get ruleSource; int get rateBps;@MoneyJsonConverter() Money get commission;// Estado desconhecido não oferece ação nenhuma.
@JsonKey(unknownEnumValue: CommissionStatus.approved) CommissionStatus get status; bool get selfApproval; String? get firstApprovedBy; String? get approvedBy; DateTime? get approvedAt; String? get rejectedBy; String? get rejectReason;
/// Create a copy of CommissionEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommissionEntryCopyWith<CommissionEntry> get copyWith => _$CommissionEntryCopyWithImpl<CommissionEntry>(this as CommissionEntry, _$identity);

  /// Serializes this CommissionEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommissionEntry&&(identical(other.commissionId, commissionId) || other.commissionId == commissionId)&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.itemsGross, itemsGross) || other.itemsGross == itemsGross)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.freight, freight) || other.freight == freight)&&(identical(other.taxes, taxes) || other.taxes == taxes)&&(identical(other.commissionBase, commissionBase) || other.commissionBase == commissionBase)&&(identical(other.base, base) || other.base == base)&&(identical(other.ruleSource, ruleSource) || other.ruleSource == ruleSource)&&(identical(other.rateBps, rateBps) || other.rateBps == rateBps)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.status, status) || other.status == status)&&(identical(other.selfApproval, selfApproval) || other.selfApproval == selfApproval)&&(identical(other.firstApprovedBy, firstApprovedBy) || other.firstApprovedBy == firstApprovedBy)&&(identical(other.approvedBy, approvedBy) || other.approvedBy == approvedBy)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.rejectedBy, rejectedBy) || other.rejectedBy == rejectedBy)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,commissionId,saleId,sellerId,customerId,closedAt,itemsGross,discount,freight,taxes,commissionBase,base,ruleSource,rateBps,commission,status,selfApproval,firstApprovedBy,approvedBy,approvedAt,rejectedBy,rejectReason]);

@override
String toString() {
  return 'CommissionEntry(commissionId: $commissionId, saleId: $saleId, sellerId: $sellerId, customerId: $customerId, closedAt: $closedAt, itemsGross: $itemsGross, discount: $discount, freight: $freight, taxes: $taxes, commissionBase: $commissionBase, base: $base, ruleSource: $ruleSource, rateBps: $rateBps, commission: $commission, status: $status, selfApproval: $selfApproval, firstApprovedBy: $firstApprovedBy, approvedBy: $approvedBy, approvedAt: $approvedAt, rejectedBy: $rejectedBy, rejectReason: $rejectReason)';
}


}

/// @nodoc
abstract mixin class $CommissionEntryCopyWith<$Res>  {
  factory $CommissionEntryCopyWith(CommissionEntry value, $Res Function(CommissionEntry) _then) = _$CommissionEntryCopyWithImpl;
@useResult
$Res call({
 String commissionId, String saleId, String sellerId, String? customerId, DateTime closedAt,@MoneyJsonConverter() Money itemsGross,@MoneyJsonConverter() Money discount,@MoneyJsonConverter() Money freight,@MoneyJsonConverter() Money taxes,@JsonKey(unknownEnumValue: CommissionBase.gross) CommissionBase commissionBase,@MoneyJsonConverter() Money base,@JsonKey(unknownEnumValue: RuleSource.standard) RuleSource ruleSource, int rateBps,@MoneyJsonConverter() Money commission,@JsonKey(unknownEnumValue: CommissionStatus.approved) CommissionStatus status, bool selfApproval, String? firstApprovedBy, String? approvedBy, DateTime? approvedAt, String? rejectedBy, String? rejectReason
});




}
/// @nodoc
class _$CommissionEntryCopyWithImpl<$Res>
    implements $CommissionEntryCopyWith<$Res> {
  _$CommissionEntryCopyWithImpl(this._self, this._then);

  final CommissionEntry _self;
  final $Res Function(CommissionEntry) _then;

/// Create a copy of CommissionEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? commissionId = null,Object? saleId = null,Object? sellerId = null,Object? customerId = freezed,Object? closedAt = null,Object? itemsGross = null,Object? discount = null,Object? freight = null,Object? taxes = null,Object? commissionBase = null,Object? base = null,Object? ruleSource = null,Object? rateBps = null,Object? commission = null,Object? status = null,Object? selfApproval = null,Object? firstApprovedBy = freezed,Object? approvedBy = freezed,Object? approvedAt = freezed,Object? rejectedBy = freezed,Object? rejectReason = freezed,}) {
  return _then(_self.copyWith(
commissionId: null == commissionId ? _self.commissionId : commissionId // ignore: cast_nullable_to_non_nullable
as String,saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,closedAt: null == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemsGross: null == itemsGross ? _self.itemsGross : itemsGross // ignore: cast_nullable_to_non_nullable
as Money,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as Money,freight: null == freight ? _self.freight : freight // ignore: cast_nullable_to_non_nullable
as Money,taxes: null == taxes ? _self.taxes : taxes // ignore: cast_nullable_to_non_nullable
as Money,commissionBase: null == commissionBase ? _self.commissionBase : commissionBase // ignore: cast_nullable_to_non_nullable
as CommissionBase,base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as Money,ruleSource: null == ruleSource ? _self.ruleSource : ruleSource // ignore: cast_nullable_to_non_nullable
as RuleSource,rateBps: null == rateBps ? _self.rateBps : rateBps // ignore: cast_nullable_to_non_nullable
as int,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommissionStatus,selfApproval: null == selfApproval ? _self.selfApproval : selfApproval // ignore: cast_nullable_to_non_nullable
as bool,firstApprovedBy: freezed == firstApprovedBy ? _self.firstApprovedBy : firstApprovedBy // ignore: cast_nullable_to_non_nullable
as String?,approvedBy: freezed == approvedBy ? _self.approvedBy : approvedBy // ignore: cast_nullable_to_non_nullable
as String?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rejectedBy: freezed == rejectedBy ? _self.rejectedBy : rejectedBy // ignore: cast_nullable_to_non_nullable
as String?,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommissionEntry].
extension CommissionEntryPatterns on CommissionEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommissionEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommissionEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommissionEntry value)  $default,){
final _that = this;
switch (_that) {
case _CommissionEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommissionEntry value)?  $default,){
final _that = this;
switch (_that) {
case _CommissionEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String commissionId,  String saleId,  String sellerId,  String? customerId,  DateTime closedAt, @MoneyJsonConverter()  Money itemsGross, @MoneyJsonConverter()  Money discount, @MoneyJsonConverter()  Money freight, @MoneyJsonConverter()  Money taxes, @JsonKey(unknownEnumValue: CommissionBase.gross)  CommissionBase commissionBase, @MoneyJsonConverter()  Money base, @JsonKey(unknownEnumValue: RuleSource.standard)  RuleSource ruleSource,  int rateBps, @MoneyJsonConverter()  Money commission, @JsonKey(unknownEnumValue: CommissionStatus.approved)  CommissionStatus status,  bool selfApproval,  String? firstApprovedBy,  String? approvedBy,  DateTime? approvedAt,  String? rejectedBy,  String? rejectReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommissionEntry() when $default != null:
return $default(_that.commissionId,_that.saleId,_that.sellerId,_that.customerId,_that.closedAt,_that.itemsGross,_that.discount,_that.freight,_that.taxes,_that.commissionBase,_that.base,_that.ruleSource,_that.rateBps,_that.commission,_that.status,_that.selfApproval,_that.firstApprovedBy,_that.approvedBy,_that.approvedAt,_that.rejectedBy,_that.rejectReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String commissionId,  String saleId,  String sellerId,  String? customerId,  DateTime closedAt, @MoneyJsonConverter()  Money itemsGross, @MoneyJsonConverter()  Money discount, @MoneyJsonConverter()  Money freight, @MoneyJsonConverter()  Money taxes, @JsonKey(unknownEnumValue: CommissionBase.gross)  CommissionBase commissionBase, @MoneyJsonConverter()  Money base, @JsonKey(unknownEnumValue: RuleSource.standard)  RuleSource ruleSource,  int rateBps, @MoneyJsonConverter()  Money commission, @JsonKey(unknownEnumValue: CommissionStatus.approved)  CommissionStatus status,  bool selfApproval,  String? firstApprovedBy,  String? approvedBy,  DateTime? approvedAt,  String? rejectedBy,  String? rejectReason)  $default,) {final _that = this;
switch (_that) {
case _CommissionEntry():
return $default(_that.commissionId,_that.saleId,_that.sellerId,_that.customerId,_that.closedAt,_that.itemsGross,_that.discount,_that.freight,_that.taxes,_that.commissionBase,_that.base,_that.ruleSource,_that.rateBps,_that.commission,_that.status,_that.selfApproval,_that.firstApprovedBy,_that.approvedBy,_that.approvedAt,_that.rejectedBy,_that.rejectReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String commissionId,  String saleId,  String sellerId,  String? customerId,  DateTime closedAt, @MoneyJsonConverter()  Money itemsGross, @MoneyJsonConverter()  Money discount, @MoneyJsonConverter()  Money freight, @MoneyJsonConverter()  Money taxes, @JsonKey(unknownEnumValue: CommissionBase.gross)  CommissionBase commissionBase, @MoneyJsonConverter()  Money base, @JsonKey(unknownEnumValue: RuleSource.standard)  RuleSource ruleSource,  int rateBps, @MoneyJsonConverter()  Money commission, @JsonKey(unknownEnumValue: CommissionStatus.approved)  CommissionStatus status,  bool selfApproval,  String? firstApprovedBy,  String? approvedBy,  DateTime? approvedAt,  String? rejectedBy,  String? rejectReason)?  $default,) {final _that = this;
switch (_that) {
case _CommissionEntry() when $default != null:
return $default(_that.commissionId,_that.saleId,_that.sellerId,_that.customerId,_that.closedAt,_that.itemsGross,_that.discount,_that.freight,_that.taxes,_that.commissionBase,_that.base,_that.ruleSource,_that.rateBps,_that.commission,_that.status,_that.selfApproval,_that.firstApprovedBy,_that.approvedBy,_that.approvedAt,_that.rejectedBy,_that.rejectReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommissionEntry implements CommissionEntry {
  const _CommissionEntry({required this.commissionId, required this.saleId, required this.sellerId, this.customerId, required this.closedAt, @MoneyJsonConverter() required this.itemsGross, @MoneyJsonConverter() required this.discount, @MoneyJsonConverter() required this.freight, @MoneyJsonConverter() required this.taxes, @JsonKey(unknownEnumValue: CommissionBase.gross) required this.commissionBase, @MoneyJsonConverter() required this.base, @JsonKey(unknownEnumValue: RuleSource.standard) required this.ruleSource, required this.rateBps, @MoneyJsonConverter() required this.commission, @JsonKey(unknownEnumValue: CommissionStatus.approved) required this.status, required this.selfApproval, this.firstApprovedBy, this.approvedBy, this.approvedAt, this.rejectedBy, this.rejectReason});
  factory _CommissionEntry.fromJson(Map<String, dynamic> json) => _$CommissionEntryFromJson(json);

@override final  String commissionId;
@override final  String saleId;
@override final  String sellerId;
@override final  String? customerId;
@override final  DateTime closedAt;
@override@MoneyJsonConverter() final  Money itemsGross;
@override@MoneyJsonConverter() final  Money discount;
@override@MoneyJsonConverter() final  Money freight;
@override@MoneyJsonConverter() final  Money taxes;
@override@JsonKey(unknownEnumValue: CommissionBase.gross) final  CommissionBase commissionBase;
@override@MoneyJsonConverter() final  Money base;
@override@JsonKey(unknownEnumValue: RuleSource.standard) final  RuleSource ruleSource;
@override final  int rateBps;
@override@MoneyJsonConverter() final  Money commission;
// Estado desconhecido não oferece ação nenhuma.
@override@JsonKey(unknownEnumValue: CommissionStatus.approved) final  CommissionStatus status;
@override final  bool selfApproval;
@override final  String? firstApprovedBy;
@override final  String? approvedBy;
@override final  DateTime? approvedAt;
@override final  String? rejectedBy;
@override final  String? rejectReason;

/// Create a copy of CommissionEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommissionEntryCopyWith<_CommissionEntry> get copyWith => __$CommissionEntryCopyWithImpl<_CommissionEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommissionEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommissionEntry&&(identical(other.commissionId, commissionId) || other.commissionId == commissionId)&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt)&&(identical(other.itemsGross, itemsGross) || other.itemsGross == itemsGross)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.freight, freight) || other.freight == freight)&&(identical(other.taxes, taxes) || other.taxes == taxes)&&(identical(other.commissionBase, commissionBase) || other.commissionBase == commissionBase)&&(identical(other.base, base) || other.base == base)&&(identical(other.ruleSource, ruleSource) || other.ruleSource == ruleSource)&&(identical(other.rateBps, rateBps) || other.rateBps == rateBps)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.status, status) || other.status == status)&&(identical(other.selfApproval, selfApproval) || other.selfApproval == selfApproval)&&(identical(other.firstApprovedBy, firstApprovedBy) || other.firstApprovedBy == firstApprovedBy)&&(identical(other.approvedBy, approvedBy) || other.approvedBy == approvedBy)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.rejectedBy, rejectedBy) || other.rejectedBy == rejectedBy)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,commissionId,saleId,sellerId,customerId,closedAt,itemsGross,discount,freight,taxes,commissionBase,base,ruleSource,rateBps,commission,status,selfApproval,firstApprovedBy,approvedBy,approvedAt,rejectedBy,rejectReason]);

@override
String toString() {
  return 'CommissionEntry(commissionId: $commissionId, saleId: $saleId, sellerId: $sellerId, customerId: $customerId, closedAt: $closedAt, itemsGross: $itemsGross, discount: $discount, freight: $freight, taxes: $taxes, commissionBase: $commissionBase, base: $base, ruleSource: $ruleSource, rateBps: $rateBps, commission: $commission, status: $status, selfApproval: $selfApproval, firstApprovedBy: $firstApprovedBy, approvedBy: $approvedBy, approvedAt: $approvedAt, rejectedBy: $rejectedBy, rejectReason: $rejectReason)';
}


}

/// @nodoc
abstract mixin class _$CommissionEntryCopyWith<$Res> implements $CommissionEntryCopyWith<$Res> {
  factory _$CommissionEntryCopyWith(_CommissionEntry value, $Res Function(_CommissionEntry) _then) = __$CommissionEntryCopyWithImpl;
@override @useResult
$Res call({
 String commissionId, String saleId, String sellerId, String? customerId, DateTime closedAt,@MoneyJsonConverter() Money itemsGross,@MoneyJsonConverter() Money discount,@MoneyJsonConverter() Money freight,@MoneyJsonConverter() Money taxes,@JsonKey(unknownEnumValue: CommissionBase.gross) CommissionBase commissionBase,@MoneyJsonConverter() Money base,@JsonKey(unknownEnumValue: RuleSource.standard) RuleSource ruleSource, int rateBps,@MoneyJsonConverter() Money commission,@JsonKey(unknownEnumValue: CommissionStatus.approved) CommissionStatus status, bool selfApproval, String? firstApprovedBy, String? approvedBy, DateTime? approvedAt, String? rejectedBy, String? rejectReason
});




}
/// @nodoc
class __$CommissionEntryCopyWithImpl<$Res>
    implements _$CommissionEntryCopyWith<$Res> {
  __$CommissionEntryCopyWithImpl(this._self, this._then);

  final _CommissionEntry _self;
  final $Res Function(_CommissionEntry) _then;

/// Create a copy of CommissionEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? commissionId = null,Object? saleId = null,Object? sellerId = null,Object? customerId = freezed,Object? closedAt = null,Object? itemsGross = null,Object? discount = null,Object? freight = null,Object? taxes = null,Object? commissionBase = null,Object? base = null,Object? ruleSource = null,Object? rateBps = null,Object? commission = null,Object? status = null,Object? selfApproval = null,Object? firstApprovedBy = freezed,Object? approvedBy = freezed,Object? approvedAt = freezed,Object? rejectedBy = freezed,Object? rejectReason = freezed,}) {
  return _then(_CommissionEntry(
commissionId: null == commissionId ? _self.commissionId : commissionId // ignore: cast_nullable_to_non_nullable
as String,saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as String,sellerId: null == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as String,customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String?,closedAt: null == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemsGross: null == itemsGross ? _self.itemsGross : itemsGross // ignore: cast_nullable_to_non_nullable
as Money,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as Money,freight: null == freight ? _self.freight : freight // ignore: cast_nullable_to_non_nullable
as Money,taxes: null == taxes ? _self.taxes : taxes // ignore: cast_nullable_to_non_nullable
as Money,commissionBase: null == commissionBase ? _self.commissionBase : commissionBase // ignore: cast_nullable_to_non_nullable
as CommissionBase,base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as Money,ruleSource: null == ruleSource ? _self.ruleSource : ruleSource // ignore: cast_nullable_to_non_nullable
as RuleSource,rateBps: null == rateBps ? _self.rateBps : rateBps // ignore: cast_nullable_to_non_nullable
as int,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommissionStatus,selfApproval: null == selfApproval ? _self.selfApproval : selfApproval // ignore: cast_nullable_to_non_nullable
as bool,firstApprovedBy: freezed == firstApprovedBy ? _self.firstApprovedBy : firstApprovedBy // ignore: cast_nullable_to_non_nullable
as String?,approvedBy: freezed == approvedBy ? _self.approvedBy : approvedBy // ignore: cast_nullable_to_non_nullable
as String?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rejectedBy: freezed == rejectedBy ? _self.rejectedBy : rejectedBy // ignore: cast_nullable_to_non_nullable
as String?,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
