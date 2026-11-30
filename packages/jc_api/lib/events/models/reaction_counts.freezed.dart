// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reaction_counts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReactionCounts {


/// Create a copy of ReactionCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReactionCountsCopyWith<ReactionCounts> get copyWith => _$ReactionCountsCopyWithImpl<ReactionCounts>(this as ReactionCounts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReactionCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReactionCounts&&(identical(other.like, _this.like) || other.like == _this.like)&&(identical(other.heart, _this.heart) || other.heart == _this.heart)&&(identical(other.celebrate, _this.celebrate) || other.celebrate == _this.celebrate)&&(identical(other.clap, _this.clap) || other.clap == _this.clap)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as ReactionCounts;
  return Object.hash(runtimeType,_this.like,_this.heart,_this.celebrate,_this.clap,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as ReactionCounts;
  return 'ReactionCounts(like: ${_this.like}, heart: ${_this.heart}, celebrate: ${_this.celebrate}, clap: ${_this.clap}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $ReactionCountsCopyWith<$Res>  {
  factory $ReactionCountsCopyWith(ReactionCounts value, $Res Function(ReactionCounts) _then) = _$ReactionCountsCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: ReactionCounts._read_like, toJson: ReactionCounts._write_like) int like,@JsonKey(required: true, disallowNullValue: true, fromJson: ReactionCounts._read_heart, toJson: ReactionCounts._write_heart) int heart,@JsonKey(required: true, disallowNullValue: true, fromJson: ReactionCounts._read_celebrate, toJson: ReactionCounts._write_celebrate) int celebrate,@JsonKey(required: true, disallowNullValue: true, fromJson: ReactionCounts._read_clap, toJson: ReactionCounts._write_clap) int clap,@JsonKey(readValue: ReactionCounts._extras, fromJson: ReactionCounts._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$ReactionCountsCopyWithImpl<$Res>
    implements $ReactionCountsCopyWith<$Res> {
  _$ReactionCountsCopyWithImpl(this._self, this._then);

  final ReactionCounts _self;
  final $Res Function(ReactionCounts) _then;

/// Create a copy of ReactionCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? like = null,Object? heart = null,Object? celebrate = null,Object? clap = null,Object? additionalProperties = null,}) {
  return _then(ReactionCounts(
like: null == like ? _self.like : like // ignore: cast_nullable_to_non_nullable
as int,heart: null == heart ? _self.heart : heart // ignore: cast_nullable_to_non_nullable
as int,celebrate: null == celebrate ? _self.celebrate : celebrate // ignore: cast_nullable_to_non_nullable
as int,clap: null == clap ? _self.clap : clap // ignore: cast_nullable_to_non_nullable
as int,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReactionCounts].
extension ReactionCountsPatterns on ReactionCounts {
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
