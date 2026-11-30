// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audience_input_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AudienceInputRequest {


/// Create a copy of AudienceInputRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceInputRequestCopyWith<AudienceInputRequest> get copyWith => _$AudienceInputRequestCopyWithImpl<AudienceInputRequest>(this as AudienceInputRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AudienceInputRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudienceInputRequest&&const DeepCollectionEquality().equals(other.gradeIds, _this.gradeIds)&&const DeepCollectionEquality().equals(other.classIds, _this.classIds)&&const DeepCollectionEquality().equals(other.houseIds, _this.houseIds)&&const DeepCollectionEquality().equals(other.groupIds, _this.groupIds)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as AudienceInputRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.gradeIds),const DeepCollectionEquality().hash(_this.classIds),const DeepCollectionEquality().hash(_this.houseIds),const DeepCollectionEquality().hash(_this.groupIds),const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as AudienceInputRequest;
  return 'AudienceInputRequest(gradeIds: ${_this.gradeIds}, classIds: ${_this.classIds}, houseIds: ${_this.houseIds}, groupIds: ${_this.groupIds}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $AudienceInputRequestCopyWith<$Res>  {
  factory $AudienceInputRequestCopyWith(AudienceInputRequest value, $Res Function(AudienceInputRequest) _then) = _$AudienceInputRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "grade_ids", disallowNullValue: true, includeIfNull: false) List<String>? gradeIds,@JsonKey(name: "class_ids", disallowNullValue: true, includeIfNull: false) List<String>? classIds,@JsonKey(name: "house_ids", disallowNullValue: true, includeIfNull: false) List<String>? houseIds,@JsonKey(name: "group_ids", disallowNullValue: true, includeIfNull: false) List<String>? groupIds,@JsonKey(readValue: AudienceInputRequest._extras, fromJson: AudienceInputRequest._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$AudienceInputRequestCopyWithImpl<$Res>
    implements $AudienceInputRequestCopyWith<$Res> {
  _$AudienceInputRequestCopyWithImpl(this._self, this._then);

  final AudienceInputRequest _self;
  final $Res Function(AudienceInputRequest) _then;

/// Create a copy of AudienceInputRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gradeIds = freezed,Object? classIds = freezed,Object? houseIds = freezed,Object? groupIds = freezed,Object? additionalProperties = null,}) {
  return _then(AudienceInputRequest(
gradeIds: freezed == gradeIds ? _self.gradeIds : gradeIds // ignore: cast_nullable_to_non_nullable
as List<String>?,classIds: freezed == classIds ? _self.classIds : classIds // ignore: cast_nullable_to_non_nullable
as List<String>?,houseIds: freezed == houseIds ? _self.houseIds : houseIds // ignore: cast_nullable_to_non_nullable
as List<String>?,groupIds: freezed == groupIds ? _self.groupIds : groupIds // ignore: cast_nullable_to_non_nullable
as List<String>?,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudienceInputRequest].
extension AudienceInputRequestPatterns on AudienceInputRequest {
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
