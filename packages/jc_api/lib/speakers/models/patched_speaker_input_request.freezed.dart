// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patched_speaker_input_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PatchedSpeakerInputRequest {


/// Create a copy of PatchedSpeakerInputRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatchedSpeakerInputRequestCopyWith<PatchedSpeakerInputRequest> get copyWith => _$PatchedSpeakerInputRequestCopyWithImpl<PatchedSpeakerInputRequest>(this as PatchedSpeakerInputRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PatchedSpeakerInputRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatchedSpeakerInputRequest&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.organisation, _this.organisation) || other.organisation == _this.organisation)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isSaved, _this.isSaved) || other.isSaved == _this.isSaved)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as PatchedSpeakerInputRequest;
  return Object.hash(runtimeType,_this.fullName,_this.title,_this.organisation,_this.email,_this.isSaved,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as PatchedSpeakerInputRequest;
  return 'PatchedSpeakerInputRequest(fullName: ${_this.fullName}, title: ${_this.title}, organisation: ${_this.organisation}, email: ${_this.email}, isSaved: ${_this.isSaved}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $PatchedSpeakerInputRequestCopyWith<$Res>  {
  factory $PatchedSpeakerInputRequestCopyWith(PatchedSpeakerInputRequest value, $Res Function(PatchedSpeakerInputRequest) _then) = _$PatchedSpeakerInputRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "full_name", disallowNullValue: true, includeIfNull: false) String? fullName,@JsonKey(disallowNullValue: true, includeIfNull: false) String? title,@JsonKey(disallowNullValue: true, includeIfNull: false) String? organisation,@JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: PatchedSpeakerInputRequest._read_email, toJson: PatchedSpeakerInputRequest._write_email) PatchedSpeakerInputRequestEmail? email,@JsonKey(name: "is_saved", disallowNullValue: true, readValue: PatchedSpeakerInputRequest._presentValue, fromJson: PatchedSpeakerInputRequest._read_isSaved, toJson: PatchedSpeakerInputRequest._write_isSaved) bool isSaved,@JsonKey(readValue: PatchedSpeakerInputRequest._extras, fromJson: PatchedSpeakerInputRequest._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$PatchedSpeakerInputRequestCopyWithImpl<$Res>
    implements $PatchedSpeakerInputRequestCopyWith<$Res> {
  _$PatchedSpeakerInputRequestCopyWithImpl(this._self, this._then);

  final PatchedSpeakerInputRequest _self;
  final $Res Function(PatchedSpeakerInputRequest) _then;

/// Create a copy of PatchedSpeakerInputRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = freezed,Object? title = freezed,Object? organisation = freezed,Object? email = freezed,Object? isSaved = null,Object? additionalProperties = null,}) {
  return _then(PatchedSpeakerInputRequest(
fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,organisation: freezed == organisation ? _self.organisation : organisation // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as PatchedSpeakerInputRequestEmail?,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [PatchedSpeakerInputRequest].
extension PatchedSpeakerInputRequestPatterns on PatchedSpeakerInputRequest {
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
