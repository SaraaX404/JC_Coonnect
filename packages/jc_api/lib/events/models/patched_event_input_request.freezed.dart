// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patched_event_input_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PatchedEventInputRequest {


/// Create a copy of PatchedEventInputRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatchedEventInputRequestCopyWith<PatchedEventInputRequest> get copyWith => _$PatchedEventInputRequestCopyWithImpl<PatchedEventInputRequest>(this as PatchedEventInputRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PatchedEventInputRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatchedEventInputRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.organizerDepartmentId, _this.organizerDepartmentId) || other.organizerDepartmentId == _this.organizerDepartmentId)&&(identical(other.organizerMemberId, _this.organizerMemberId) || other.organizerMemberId == _this.organizerMemberId)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.coverImageKey, _this.coverImageKey) || other.coverImageKey == _this.coverImageKey)&&(identical(other.rsvpEnabled, _this.rsvpEnabled) || other.rsvpEnabled == _this.rsvpEnabled)&&(identical(other.waitlistEnabled, _this.waitlistEnabled) || other.waitlistEnabled == _this.waitlistEnabled)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.isDonationFunded, _this.isDonationFunded) || other.isDonationFunded == _this.isDonationFunded)&&(identical(other.fundingGoalMinor, _this.fundingGoalMinor) || other.fundingGoalMinor == _this.fundingGoalMinor)&&(identical(other.fundingDescription, _this.fundingDescription) || other.fundingDescription == _this.fundingDescription)&&(identical(other.audienceScope, _this.audienceScope) || other.audienceScope == _this.audienceScope)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as PatchedEventInputRequest;
  return Object.hash(runtimeType,_this.title,_this.categoryId,_this.locationId,_this.organizerDepartmentId,_this.organizerMemberId,_this.startsAt,_this.endsAt,_this.description,_this.coverImageKey,_this.rsvpEnabled,_this.waitlistEnabled,_this.capacity,_this.isDonationFunded,_this.fundingGoalMinor,_this.fundingDescription,_this.audienceScope,_this.audience,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as PatchedEventInputRequest;
  return 'PatchedEventInputRequest(title: ${_this.title}, categoryId: ${_this.categoryId}, locationId: ${_this.locationId}, organizerDepartmentId: ${_this.organizerDepartmentId}, organizerMemberId: ${_this.organizerMemberId}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, description: ${_this.description}, coverImageKey: ${_this.coverImageKey}, rsvpEnabled: ${_this.rsvpEnabled}, waitlistEnabled: ${_this.waitlistEnabled}, capacity: ${_this.capacity}, isDonationFunded: ${_this.isDonationFunded}, fundingGoalMinor: ${_this.fundingGoalMinor}, fundingDescription: ${_this.fundingDescription}, audienceScope: ${_this.audienceScope}, audience: ${_this.audience}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $PatchedEventInputRequestCopyWith<$Res>  {
  factory $PatchedEventInputRequestCopyWith(PatchedEventInputRequest value, $Res Function(PatchedEventInputRequest) _then) = _$PatchedEventInputRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(disallowNullValue: true, includeIfNull: false) String? title,@JsonKey(name: "category_id", disallowNullValue: true, includeIfNull: false) String? categoryId,@JsonKey(name: "location_id", disallowNullValue: true, includeIfNull: false) String? locationId,@JsonKey(name: "organizer_department_id", includeIfNull: false) String? organizerDepartmentId,@JsonKey(name: "organizer_member_id", includeIfNull: false) String? organizerMemberId,@JsonKey(name: "starts_at", disallowNullValue: true, includeIfNull: false, fromJson: PatchedEventInputRequest._read_startsAt, toJson: PatchedEventInputRequest._write_startsAt) DateTime? startsAt,@JsonKey(name: "ends_at", disallowNullValue: true, includeIfNull: false, fromJson: PatchedEventInputRequest._read_endsAt, toJson: PatchedEventInputRequest._write_endsAt) DateTime? endsAt,@JsonKey(disallowNullValue: true, includeIfNull: false) String? description,@JsonKey(name: "cover_image_key", disallowNullValue: true, includeIfNull: false) String? coverImageKey,@JsonKey(name: "rsvp_enabled", disallowNullValue: true, includeIfNull: false) bool? rsvpEnabled,@JsonKey(name: "waitlist_enabled", disallowNullValue: true, includeIfNull: false) bool? waitlistEnabled,@JsonKey(includeIfNull: false, fromJson: PatchedEventInputRequest._read_capacity, toJson: PatchedEventInputRequest._write_capacity) int? capacity,@JsonKey(name: "is_donation_funded", disallowNullValue: true, includeIfNull: false) bool? isDonationFunded,@JsonKey(name: "funding_goal_minor", includeIfNull: false, fromJson: PatchedEventInputRequest._read_fundingGoalMinor, toJson: PatchedEventInputRequest._write_fundingGoalMinor) int? fundingGoalMinor,@JsonKey(name: "funding_description", disallowNullValue: true, includeIfNull: false) String? fundingDescription,@JsonKey(name: "audience_scope", disallowNullValue: true, includeIfNull: false, fromJson: PatchedEventInputRequest._read_audienceScope, toJson: PatchedEventInputRequest._write_audienceScope) AudienceScopeEnum? audienceScope,@JsonKey(disallowNullValue: true, includeIfNull: false) AudienceInputRequest? audience,@JsonKey(readValue: PatchedEventInputRequest._extras, fromJson: PatchedEventInputRequest._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});


$AudienceInputRequestCopyWith<$Res>? get audience;

}
/// @nodoc
class _$PatchedEventInputRequestCopyWithImpl<$Res>
    implements $PatchedEventInputRequestCopyWith<$Res> {
  _$PatchedEventInputRequestCopyWithImpl(this._self, this._then);

  final PatchedEventInputRequest _self;
  final $Res Function(PatchedEventInputRequest) _then;

/// Create a copy of PatchedEventInputRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? categoryId = freezed,Object? locationId = freezed,Object? organizerDepartmentId = freezed,Object? organizerMemberId = freezed,Object? startsAt = freezed,Object? endsAt = freezed,Object? description = freezed,Object? coverImageKey = freezed,Object? rsvpEnabled = freezed,Object? waitlistEnabled = freezed,Object? capacity = freezed,Object? isDonationFunded = freezed,Object? fundingGoalMinor = freezed,Object? fundingDescription = freezed,Object? audienceScope = freezed,Object? audience = freezed,Object? additionalProperties = null,}) {
  return _then(PatchedEventInputRequest(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,organizerDepartmentId: freezed == organizerDepartmentId ? _self.organizerDepartmentId : organizerDepartmentId // ignore: cast_nullable_to_non_nullable
as String?,organizerMemberId: freezed == organizerMemberId ? _self.organizerMemberId : organizerMemberId // ignore: cast_nullable_to_non_nullable
as String?,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverImageKey: freezed == coverImageKey ? _self.coverImageKey : coverImageKey // ignore: cast_nullable_to_non_nullable
as String?,rsvpEnabled: freezed == rsvpEnabled ? _self.rsvpEnabled : rsvpEnabled // ignore: cast_nullable_to_non_nullable
as bool?,waitlistEnabled: freezed == waitlistEnabled ? _self.waitlistEnabled : waitlistEnabled // ignore: cast_nullable_to_non_nullable
as bool?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,isDonationFunded: freezed == isDonationFunded ? _self.isDonationFunded : isDonationFunded // ignore: cast_nullable_to_non_nullable
as bool?,fundingGoalMinor: freezed == fundingGoalMinor ? _self.fundingGoalMinor : fundingGoalMinor // ignore: cast_nullable_to_non_nullable
as int?,fundingDescription: freezed == fundingDescription ? _self.fundingDescription : fundingDescription // ignore: cast_nullable_to_non_nullable
as String?,audienceScope: freezed == audienceScope ? _self.audienceScope : audienceScope // ignore: cast_nullable_to_non_nullable
as AudienceScopeEnum?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as AudienceInputRequest?,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}
/// Create a copy of PatchedEventInputRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceInputRequestCopyWith<$Res>? get audience {
    if (_self.audience == null) {
    return null;
  }

  return $AudienceInputRequestCopyWith<$Res>(_self.audience!, (value) {
    return _then(_self.copyWith(audience: value));
  });
}
}


/// Adds pattern-matching-related methods to [PatchedEventInputRequest].
extension PatchedEventInputRequestPatterns on PatchedEventInputRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

// dart format on
