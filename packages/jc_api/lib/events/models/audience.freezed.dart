// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audience.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Audience {


/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceCopyWith<Audience> get copyWith => _$AudienceCopyWithImpl<Audience>(this as Audience, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Audience;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Audience&&const DeepCollectionEquality().equals(other.grades, _this.grades)&&const DeepCollectionEquality().equals(other.classes, _this.classes)&&const DeepCollectionEquality().equals(other.houses, _this.houses)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as Audience;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.grades),const DeepCollectionEquality().hash(_this.classes),const DeepCollectionEquality().hash(_this.houses),const DeepCollectionEquality().hash(_this.groups),const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as Audience;
  return 'Audience(grades: ${_this.grades}, classes: ${_this.classes}, houses: ${_this.houses}, groups: ${_this.groups}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $AudienceCopyWith<$Res>  {
  factory $AudienceCopyWith(Audience value, $Res Function(Audience) _then) = _$AudienceCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<Ref> grades,@JsonKey(required: true, disallowNullValue: true) List<Ref> classes,@JsonKey(required: true, disallowNullValue: true) List<Ref> houses,@JsonKey(required: true, disallowNullValue: true) List<Ref> groups,@JsonKey(readValue: Audience._extras, fromJson: Audience._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$AudienceCopyWithImpl<$Res>
    implements $AudienceCopyWith<$Res> {
  _$AudienceCopyWithImpl(this._self, this._then);

  final Audience _self;
  final $Res Function(Audience) _then;

/// Create a copy of Audience
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? grades = null,Object? classes = null,Object? houses = null,Object? groups = null,Object? additionalProperties = null,}) {
  return _then(Audience(
grades: null == grades ? _self.grades : grades // ignore: cast_nullable_to_non_nullable
as List<Ref>,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<Ref>,houses: null == houses ? _self.houses : houses // ignore: cast_nullable_to_non_nullable
as List<Ref>,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<Ref>,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [Audience].
extension AudiencePatterns on Audience {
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
