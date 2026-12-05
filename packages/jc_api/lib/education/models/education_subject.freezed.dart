// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'education_subject.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EducationSubject {


/// Create a copy of EducationSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EducationSubjectCopyWith<EducationSubject> get copyWith => _$EducationSubjectCopyWithImpl<EducationSubject>(this as EducationSubject, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EducationSubject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EducationSubject&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.examBoard, _this.examBoard) || other.examBoard == _this.examBoard)&&const DeepCollectionEquality().equals(other.gradeIds, _this.gradeIds)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as EducationSubject;
  return Object.hash(runtimeType,_this.id,_this.name,_this.code,_this.category,_this.description,_this.examBoard,const DeepCollectionEquality().hash(_this.gradeIds),const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as EducationSubject;
  return 'EducationSubject(id: ${_this.id}, name: ${_this.name}, code: ${_this.code}, category: ${_this.category}, description: ${_this.description}, examBoard: ${_this.examBoard}, gradeIds: ${_this.gradeIds}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $EducationSubjectCopyWith<$Res>  {
  factory $EducationSubjectCopyWith(EducationSubject value, $Res Function(EducationSubject) _then) = _$EducationSubjectCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String id,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true, fromJson: EducationSubject._read_category, toJson: EducationSubject._write_category) CategoryEnum category,@JsonKey(required: true, disallowNullValue: true) String description,@JsonKey(name: "exam_board", required: true, disallowNullValue: true) String examBoard,@JsonKey(name: "grade_ids", required: true, disallowNullValue: true) List<String> gradeIds,@JsonKey(readValue: EducationSubject._extras, fromJson: EducationSubject._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$EducationSubjectCopyWithImpl<$Res>
    implements $EducationSubjectCopyWith<$Res> {
  _$EducationSubjectCopyWithImpl(this._self, this._then);

  final EducationSubject _self;
  final $Res Function(EducationSubject) _then;

/// Create a copy of EducationSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? code = null,Object? category = null,Object? description = null,Object? examBoard = null,Object? gradeIds = null,Object? additionalProperties = null,}) {
  return _then(EducationSubject(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEnum,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,examBoard: null == examBoard ? _self.examBoard : examBoard // ignore: cast_nullable_to_non_nullable
as String,gradeIds: null == gradeIds ? _self.gradeIds : gradeIds // ignore: cast_nullable_to_non_nullable
as List<String>,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [EducationSubject].
extension EducationSubjectPatterns on EducationSubject {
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
