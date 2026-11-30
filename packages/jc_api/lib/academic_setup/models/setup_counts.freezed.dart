// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setup_counts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SetupCounts {


/// Create a copy of SetupCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupCountsCopyWith<SetupCounts> get copyWith => _$SetupCountsCopyWithImpl<SetupCounts>(this as SetupCounts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SetupCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupCounts&&(identical(other.academicYears, _this.academicYears) || other.academicYears == _this.academicYears)&&(identical(other.grades, _this.grades) || other.grades == _this.grades)&&(identical(other.academicTracks, _this.academicTracks) || other.academicTracks == _this.academicTracks)&&(identical(other.classes, _this.classes) || other.classes == _this.classes)&&(identical(other.houses, _this.houses) || other.houses == _this.houses)&&(identical(other.eventCategories, _this.eventCategories) || other.eventCategories == _this.eventCategories)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as SetupCounts;
  return Object.hash(runtimeType,_this.academicYears,_this.grades,_this.academicTracks,_this.classes,_this.houses,_this.eventCategories,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as SetupCounts;
  return 'SetupCounts(academicYears: ${_this.academicYears}, grades: ${_this.grades}, academicTracks: ${_this.academicTracks}, classes: ${_this.classes}, houses: ${_this.houses}, eventCategories: ${_this.eventCategories}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $SetupCountsCopyWith<$Res>  {
  factory $SetupCountsCopyWith(SetupCounts value, $Res Function(SetupCounts) _then) = _$SetupCountsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "academic_years", required: true, disallowNullValue: true, fromJson: SetupCounts._read_academicYears, toJson: SetupCounts._write_academicYears) int academicYears,@JsonKey(required: true, disallowNullValue: true, fromJson: SetupCounts._read_grades, toJson: SetupCounts._write_grades) int grades,@JsonKey(name: "academic_tracks", required: true, disallowNullValue: true, fromJson: SetupCounts._read_academicTracks, toJson: SetupCounts._write_academicTracks) int academicTracks,@JsonKey(required: true, disallowNullValue: true, fromJson: SetupCounts._read_classes, toJson: SetupCounts._write_classes) int classes,@JsonKey(required: true, disallowNullValue: true, fromJson: SetupCounts._read_houses, toJson: SetupCounts._write_houses) int houses,@JsonKey(name: "event_categories", required: true, disallowNullValue: true, fromJson: SetupCounts._read_eventCategories, toJson: SetupCounts._write_eventCategories) int eventCategories,@JsonKey(readValue: SetupCounts._extras, fromJson: SetupCounts._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$SetupCountsCopyWithImpl<$Res>
    implements $SetupCountsCopyWith<$Res> {
  _$SetupCountsCopyWithImpl(this._self, this._then);

  final SetupCounts _self;
  final $Res Function(SetupCounts) _then;

/// Create a copy of SetupCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? academicYears = null,Object? grades = null,Object? academicTracks = null,Object? classes = null,Object? houses = null,Object? eventCategories = null,Object? additionalProperties = null,}) {
  return _then(SetupCounts(
academicYears: null == academicYears ? _self.academicYears : academicYears // ignore: cast_nullable_to_non_nullable
as int,grades: null == grades ? _self.grades : grades // ignore: cast_nullable_to_non_nullable
as int,academicTracks: null == academicTracks ? _self.academicTracks : academicTracks // ignore: cast_nullable_to_non_nullable
as int,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as int,houses: null == houses ? _self.houses : houses // ignore: cast_nullable_to_non_nullable
as int,eventCategories: null == eventCategories ? _self.eventCategories : eventCategories // ignore: cast_nullable_to_non_nullable
as int,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [SetupCounts].
extension SetupCountsPatterns on SetupCounts {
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
