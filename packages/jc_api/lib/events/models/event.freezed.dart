// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Event {


/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventCopyWith<Event> get copyWith => _$EventCopyWithImpl<Event>(this as Event, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Event;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Event&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.organizerDepartment, _this.organizerDepartment) || other.organizerDepartment == _this.organizerDepartment)&&(identical(other.organizerMember, _this.organizerMember) || other.organizerMember == _this.organizerMember)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.rsvpEnabled, _this.rsvpEnabled) || other.rsvpEnabled == _this.rsvpEnabled)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.isDonationFunded, _this.isDonationFunded) || other.isDonationFunded == _this.isDonationFunded)&&(identical(other.fundingGoalMinor, _this.fundingGoalMinor) || other.fundingGoalMinor == _this.fundingGoalMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.goingCount, _this.goingCount) || other.goingCount == _this.goingCount)&&const DeepCollectionEquality().equals(other.goingPreview, _this.goingPreview)&&(identical(other.myRsvp, _this.myRsvp) || other.myRsvp == _this.myRsvp)&&(identical(other.spotsLeft, _this.spotsLeft) || other.spotsLeft == _this.spotsLeft)&&(identical(other.raisedMinor, _this.raisedMinor) || other.raisedMinor == _this.raisedMinor)&&(identical(other.supporterCount, _this.supporterCount) || other.supporterCount == _this.supporterCount)&&(identical(other.fundingPercent, _this.fundingPercent) || other.fundingPercent == _this.fundingPercent)&&(identical(other.archivedAt, _this.archivedAt) || other.archivedAt == _this.archivedAt)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as Event;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.category,_this.location,_this.organizerDepartment,_this.organizerMember,_this.startsAt,_this.endsAt,_this.status,_this.coverUrl,_this.rsvpEnabled,_this.capacity,_this.isDonationFunded,_this.fundingGoalMinor,_this.currency,_this.goingCount,const DeepCollectionEquality().hash(_this.goingPreview),_this.myRsvp,_this.spotsLeft,_this.raisedMinor,_this.supporterCount,_this.fundingPercent,_this.archivedAt,const DeepCollectionEquality().hash(_this.additionalProperties)]);
}

@override
String toString() {
  final _this = this as Event;
  return 'Event(id: ${_this.id}, title: ${_this.title}, category: ${_this.category}, location: ${_this.location}, organizerDepartment: ${_this.organizerDepartment}, organizerMember: ${_this.organizerMember}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, status: ${_this.status}, coverUrl: ${_this.coverUrl}, rsvpEnabled: ${_this.rsvpEnabled}, capacity: ${_this.capacity}, isDonationFunded: ${_this.isDonationFunded}, fundingGoalMinor: ${_this.fundingGoalMinor}, currency: ${_this.currency}, goingCount: ${_this.goingCount}, goingPreview: ${_this.goingPreview}, myRsvp: ${_this.myRsvp}, spotsLeft: ${_this.spotsLeft}, raisedMinor: ${_this.raisedMinor}, supporterCount: ${_this.supporterCount}, fundingPercent: ${_this.fundingPercent}, archivedAt: ${_this.archivedAt}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $EventCopyWith<$Res>  {
  factory $EventCopyWith(Event value, $Res Function(Event) _then) = _$EventCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String id,@JsonKey(required: true, disallowNullValue: true) String title,@JsonKey(required: true, disallowNullValue: true) CategoryRef category,@JsonKey(required: true, disallowNullValue: true) LocationRef location,@JsonKey(name: "organizer_department", required: true) Ref? organizerDepartment,@JsonKey(name: "organizer_member", required: true) MemberRef? organizerMember,@JsonKey(name: "starts_at", required: true, disallowNullValue: true, fromJson: Event._read_startsAt, toJson: Event._write_startsAt) DateTime startsAt,@JsonKey(name: "ends_at", required: true, disallowNullValue: true, fromJson: Event._read_endsAt, toJson: Event._write_endsAt) DateTime endsAt,@JsonKey(required: true, disallowNullValue: true, fromJson: Event._read_status, toJson: Event._write_status) EventStatusEnum status,@JsonKey(name: "cover_url", required: true) String? coverUrl,@JsonKey(name: "rsvp_enabled", required: true, disallowNullValue: true) bool rsvpEnabled,@JsonKey(required: true, fromJson: Event._read_capacity, toJson: Event._write_capacity) int? capacity,@JsonKey(name: "is_donation_funded", required: true, disallowNullValue: true) bool isDonationFunded,@JsonKey(name: "funding_goal_minor", required: true, fromJson: Event._read_fundingGoalMinor, toJson: Event._write_fundingGoalMinor) int? fundingGoalMinor,@JsonKey(required: true, disallowNullValue: true) String currency,@JsonKey(name: "going_count", required: true, disallowNullValue: true, fromJson: Event._read_goingCount, toJson: Event._write_goingCount) int goingCount,@JsonKey(name: "going_preview", required: true, disallowNullValue: true) List<Participant> goingPreview,@JsonKey(name: "my_rsvp", required: true, fromJson: Event._read_myRsvp, toJson: Event._write_myRsvp) MyRsvpEnum? myRsvp,@JsonKey(name: "spots_left", required: true, fromJson: Event._read_spotsLeft, toJson: Event._write_spotsLeft) int? spotsLeft,@JsonKey(name: "raised_minor", required: true, disallowNullValue: true, fromJson: Event._read_raisedMinor, toJson: Event._write_raisedMinor) int raisedMinor,@JsonKey(name: "supporter_count", required: true, disallowNullValue: true, fromJson: Event._read_supporterCount, toJson: Event._write_supporterCount) int supporterCount,@JsonKey(name: "funding_percent", required: true, fromJson: Event._read_fundingPercent, toJson: Event._write_fundingPercent) int? fundingPercent,@JsonKey(name: "archived_at", required: true, fromJson: Event._read_archivedAt, toJson: Event._write_archivedAt) DateTime? archivedAt,@JsonKey(readValue: Event._extras, fromJson: Event._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});


$CategoryRefCopyWith<$Res> get category;$LocationRefCopyWith<$Res> get location;$RefCopyWith<$Res>? get organizerDepartment;$MemberRefCopyWith<$Res>? get organizerMember;

}
/// @nodoc
class _$EventCopyWithImpl<$Res>
    implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._self, this._then);

  final Event _self;
  final $Res Function(Event) _then;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? category = null,Object? location = null,Object? organizerDepartment = freezed,Object? organizerMember = freezed,Object? startsAt = null,Object? endsAt = null,Object? status = null,Object? coverUrl = freezed,Object? rsvpEnabled = null,Object? capacity = freezed,Object? isDonationFunded = null,Object? fundingGoalMinor = freezed,Object? currency = null,Object? goingCount = null,Object? goingPreview = null,Object? myRsvp = freezed,Object? spotsLeft = freezed,Object? raisedMinor = null,Object? supporterCount = null,Object? fundingPercent = freezed,Object? archivedAt = freezed,Object? additionalProperties = null,}) {
  return _then(Event(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryRef,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LocationRef,organizerDepartment: freezed == organizerDepartment ? _self.organizerDepartment : organizerDepartment // ignore: cast_nullable_to_non_nullable
as Ref?,organizerMember: freezed == organizerMember ? _self.organizerMember : organizerMember // ignore: cast_nullable_to_non_nullable
as MemberRef?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EventStatusEnum,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,rsvpEnabled: null == rsvpEnabled ? _self.rsvpEnabled : rsvpEnabled // ignore: cast_nullable_to_non_nullable
as bool,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,isDonationFunded: null == isDonationFunded ? _self.isDonationFunded : isDonationFunded // ignore: cast_nullable_to_non_nullable
as bool,fundingGoalMinor: freezed == fundingGoalMinor ? _self.fundingGoalMinor : fundingGoalMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,goingCount: null == goingCount ? _self.goingCount : goingCount // ignore: cast_nullable_to_non_nullable
as int,goingPreview: null == goingPreview ? _self.goingPreview : goingPreview // ignore: cast_nullable_to_non_nullable
as List<Participant>,myRsvp: freezed == myRsvp ? _self.myRsvp : myRsvp // ignore: cast_nullable_to_non_nullable
as MyRsvpEnum?,spotsLeft: freezed == spotsLeft ? _self.spotsLeft : spotsLeft // ignore: cast_nullable_to_non_nullable
as int?,raisedMinor: null == raisedMinor ? _self.raisedMinor : raisedMinor // ignore: cast_nullable_to_non_nullable
as int,supporterCount: null == supporterCount ? _self.supporterCount : supporterCount // ignore: cast_nullable_to_non_nullable
as int,fundingPercent: freezed == fundingPercent ? _self.fundingPercent : fundingPercent // ignore: cast_nullable_to_non_nullable
as int?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}
/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryRefCopyWith<$Res> get category {
  
  return $CategoryRefCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefCopyWith<$Res> get location {
  
  return $LocationRefCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RefCopyWith<$Res>? get organizerDepartment {
    if (_self.organizerDepartment == null) {
    return null;
  }

  return $RefCopyWith<$Res>(_self.organizerDepartment!, (value) {
    return _then(_self.copyWith(organizerDepartment: value));
  });
}/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberRefCopyWith<$Res>? get organizerMember {
    if (_self.organizerMember == null) {
    return null;
  }

  return $MemberRefCopyWith<$Res>(_self.organizerMember!, (value) {
    return _then(_self.copyWith(organizerMember: value));
  });
}
}


/// Adds pattern-matching-related methods to [Event].
extension EventPatterns on Event {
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
