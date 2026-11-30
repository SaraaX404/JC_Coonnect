// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_input_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionInputRequest {


/// Create a copy of SessionInputRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionInputRequestCopyWith<SessionInputRequest> get copyWith => _$SessionInputRequestCopyWithImpl<SessionInputRequest>(this as SessionInputRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionInputRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionInputRequest&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.speakerId, _this.speakerId) || other.speakerId == _this.speakerId)&&(identical(other.speakerMemberId, _this.speakerMemberId) || other.speakerMemberId == _this.speakerMemberId)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as SessionInputRequest;
  return Object.hash(runtimeType,_this.title,_this.description,_this.startsAt,_this.endsAt,_this.locationId,_this.speakerId,_this.speakerMemberId,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as SessionInputRequest;
  return 'SessionInputRequest(title: ${_this.title}, description: ${_this.description}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, locationId: ${_this.locationId}, speakerId: ${_this.speakerId}, speakerMemberId: ${_this.speakerMemberId}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $SessionInputRequestCopyWith<$Res>  {
  factory $SessionInputRequestCopyWith(SessionInputRequest value, $Res Function(SessionInputRequest) _then) = _$SessionInputRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String title,@JsonKey(disallowNullValue: true, includeIfNull: false) String? description,@JsonKey(name: "starts_at", required: true, disallowNullValue: true, fromJson: SessionInputRequest._read_startsAt, toJson: SessionInputRequest._write_startsAt) DateTime startsAt,@JsonKey(name: "ends_at", required: true, disallowNullValue: true, fromJson: SessionInputRequest._read_endsAt, toJson: SessionInputRequest._write_endsAt) DateTime endsAt,@JsonKey(name: "location_id", includeIfNull: false) String? locationId,@JsonKey(name: "speaker_id", includeIfNull: false) String? speakerId,@JsonKey(name: "speaker_member_id", includeIfNull: false) String? speakerMemberId,@JsonKey(readValue: SessionInputRequest._extras, fromJson: SessionInputRequest._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$SessionInputRequestCopyWithImpl<$Res>
    implements $SessionInputRequestCopyWith<$Res> {
  _$SessionInputRequestCopyWithImpl(this._self, this._then);

  final SessionInputRequest _self;
  final $Res Function(SessionInputRequest) _then;

/// Create a copy of SessionInputRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = freezed,Object? startsAt = null,Object? endsAt = null,Object? locationId = freezed,Object? speakerId = freezed,Object? speakerMemberId = freezed,Object? additionalProperties = null,}) {
  return _then(SessionInputRequest(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,speakerId: freezed == speakerId ? _self.speakerId : speakerId // ignore: cast_nullable_to_non_nullable
as String?,speakerMemberId: freezed == speakerMemberId ? _self.speakerMemberId : speakerMemberId // ignore: cast_nullable_to_non_nullable
as String?,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionInputRequest].
extension SessionInputRequestPatterns on SessionInputRequest {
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
