// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_rsvp_enum.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyRsvpEnumKnown {


/// Create a copy of MyRsvpEnumKnown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyRsvpEnumKnownCopyWith<MyRsvpEnumKnown> get copyWith => _$MyRsvpEnumKnownCopyWithImpl<MyRsvpEnumKnown>(this as MyRsvpEnumKnown, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyRsvpEnumKnown;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyRsvpEnumKnown&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as MyRsvpEnumKnown;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as MyRsvpEnumKnown;
  return 'MyRsvpEnumKnown(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $MyRsvpEnumKnownCopyWith<$Res>  {
  factory $MyRsvpEnumKnownCopyWith(MyRsvpEnumKnown value, $Res Function(MyRsvpEnumKnown) _then) = _$MyRsvpEnumKnownCopyWithImpl;
@useResult
$Res call({
 MyRsvpEnumValue value
});




}
/// @nodoc
class _$MyRsvpEnumKnownCopyWithImpl<$Res>
    implements $MyRsvpEnumKnownCopyWith<$Res> {
  _$MyRsvpEnumKnownCopyWithImpl(this._self, this._then);

  final MyRsvpEnumKnown _self;
  final $Res Function(MyRsvpEnumKnown) _then;

/// Create a copy of MyRsvpEnumKnown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(MyRsvpEnumKnown(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as MyRsvpEnumValue,
  ));
}

}


/// Adds pattern-matching-related methods to [MyRsvpEnumKnown].
extension MyRsvpEnumKnownPatterns on MyRsvpEnumKnown {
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

/// @nodoc
mixin _$MyRsvpEnumUnknown {


/// Create a copy of MyRsvpEnumUnknown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyRsvpEnumUnknownCopyWith<MyRsvpEnumUnknown> get copyWith => _$MyRsvpEnumUnknownCopyWithImpl<MyRsvpEnumUnknown>(this as MyRsvpEnumUnknown, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyRsvpEnumUnknown;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyRsvpEnumUnknown&&(identical(other.rawValue, _this.rawValue) || other.rawValue == _this.rawValue));
}


@override
int get hashCode {
  final _this = this as MyRsvpEnumUnknown;
  return Object.hash(runtimeType,_this.rawValue);
}

@override
String toString() {
  final _this = this as MyRsvpEnumUnknown;
  return 'MyRsvpEnumUnknown(rawValue: ${_this.rawValue})';
}


}

/// @nodoc
abstract mixin class $MyRsvpEnumUnknownCopyWith<$Res>  {
  factory $MyRsvpEnumUnknownCopyWith(MyRsvpEnumUnknown value, $Res Function(MyRsvpEnumUnknown) _then) = _$MyRsvpEnumUnknownCopyWithImpl;
@useResult
$Res call({
 String rawValue
});




}
/// @nodoc
class _$MyRsvpEnumUnknownCopyWithImpl<$Res>
    implements $MyRsvpEnumUnknownCopyWith<$Res> {
  _$MyRsvpEnumUnknownCopyWithImpl(this._self, this._then);

  final MyRsvpEnumUnknown _self;
  final $Res Function(MyRsvpEnumUnknown) _then;

/// Create a copy of MyRsvpEnumUnknown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rawValue = null,}) {
  return _then(MyRsvpEnumUnknown(
null == rawValue ? _self.rawValue : rawValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MyRsvpEnumUnknown].
extension MyRsvpEnumUnknownPatterns on MyRsvpEnumUnknown {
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
