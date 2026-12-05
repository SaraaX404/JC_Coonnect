// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_education.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyEducation {


/// Create a copy of MyEducation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyEducationCopyWith<MyEducation> get copyWith => _$MyEducationCopyWithImpl<MyEducation>(this as MyEducation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyEducation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyEducation&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.grade, _this.grade) || other.grade == _this.grade)&&const DeepCollectionEquality().equals(other.grades, _this.grades)&&const DeepCollectionEquality().equals(other.terms, _this.terms)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&const DeepCollectionEquality().equals(other.selectedSubjectIds, _this.selectedSubjectIds)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as MyEducation;
  return Object.hash(runtimeType,_this.student,_this.grade,const DeepCollectionEquality().hash(_this.grades),const DeepCollectionEquality().hash(_this.terms),const DeepCollectionEquality().hash(_this.subjects),const DeepCollectionEquality().hash(_this.selectedSubjectIds),const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as MyEducation;
  return 'MyEducation(student: ${_this.student}, grade: ${_this.grade}, grades: ${_this.grades}, terms: ${_this.terms}, subjects: ${_this.subjects}, selectedSubjectIds: ${_this.selectedSubjectIds}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $MyEducationCopyWith<$Res>  {
  factory $MyEducationCopyWith(MyEducation value, $Res Function(MyEducation) _then) = _$MyEducationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) Ref student,@JsonKey(required: true) EducationGrade? grade,@JsonKey(required: true, disallowNullValue: true) List<EducationGrade> grades,@JsonKey(required: true, disallowNullValue: true) List<Term> terms,@JsonKey(required: true, disallowNullValue: true) List<EducationSubject> subjects,@JsonKey(name: "selected_subject_ids", required: true, disallowNullValue: true) List<String> selectedSubjectIds,@JsonKey(readValue: MyEducation._extras, fromJson: MyEducation._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});


$RefCopyWith<$Res> get student;$EducationGradeCopyWith<$Res>? get grade;

}
/// @nodoc
class _$MyEducationCopyWithImpl<$Res>
    implements $MyEducationCopyWith<$Res> {
  _$MyEducationCopyWithImpl(this._self, this._then);

  final MyEducation _self;
  final $Res Function(MyEducation) _then;

/// Create a copy of MyEducation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? grade = freezed,Object? grades = null,Object? terms = null,Object? subjects = null,Object? selectedSubjectIds = null,Object? additionalProperties = null,}) {
  return _then(MyEducation(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as Ref,grade: freezed == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as EducationGrade?,grades: null == grades ? _self.grades : grades // ignore: cast_nullable_to_non_nullable
as List<EducationGrade>,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as List<Term>,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<EducationSubject>,selectedSubjectIds: null == selectedSubjectIds ? _self.selectedSubjectIds : selectedSubjectIds // ignore: cast_nullable_to_non_nullable
as List<String>,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}
/// Create a copy of MyEducation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RefCopyWith<$Res> get student {
  
  return $RefCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of MyEducation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EducationGradeCopyWith<$Res>? get grade {
    if (_self.grade == null) {
    return null;
  }

  return $EducationGradeCopyWith<$Res>(_self.grade!, (value) {
    return _then(_self.copyWith(grade: value));
  });
}
}


/// Adds pattern-matching-related methods to [MyEducation].
extension MyEducationPatterns on MyEducation {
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
