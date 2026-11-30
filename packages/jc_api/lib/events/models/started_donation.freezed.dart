// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'started_donation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StartedDonation {


/// Create a copy of StartedDonation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedDonationCopyWith<StartedDonation> get copyWith => _$StartedDonationCopyWithImpl<StartedDonation>(this as StartedDonation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StartedDonation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedDonation&&(identical(other.donation, _this.donation) || other.donation == _this.donation)&&(identical(other.clientSecret, _this.clientSecret) || other.clientSecret == _this.clientSecret)&&(identical(other.publishableKey, _this.publishableKey) || other.publishableKey == _this.publishableKey)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as StartedDonation;
  return Object.hash(runtimeType,_this.donation,_this.clientSecret,_this.publishableKey,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as StartedDonation;
  return 'StartedDonation(donation: ${_this.donation}, clientSecret: ${_this.clientSecret}, publishableKey: ${_this.publishableKey}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $StartedDonationCopyWith<$Res>  {
  factory $StartedDonationCopyWith(StartedDonation value, $Res Function(StartedDonation) _then) = _$StartedDonationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) Donation donation,@JsonKey(name: "client_secret", required: true, disallowNullValue: true) String clientSecret,@JsonKey(name: "publishable_key", required: true, disallowNullValue: true) String publishableKey,@JsonKey(readValue: StartedDonation._extras, fromJson: StartedDonation._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});


$DonationCopyWith<$Res> get donation;

}
/// @nodoc
class _$StartedDonationCopyWithImpl<$Res>
    implements $StartedDonationCopyWith<$Res> {
  _$StartedDonationCopyWithImpl(this._self, this._then);

  final StartedDonation _self;
  final $Res Function(StartedDonation) _then;

/// Create a copy of StartedDonation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? donation = null,Object? clientSecret = null,Object? publishableKey = null,Object? additionalProperties = null,}) {
  return _then(StartedDonation(
donation: null == donation ? _self.donation : donation // ignore: cast_nullable_to_non_nullable
as Donation,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,publishableKey: null == publishableKey ? _self.publishableKey : publishableKey // ignore: cast_nullable_to_non_nullable
as String,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}
/// Create a copy of StartedDonation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DonationCopyWith<$Res> get donation {
  
  return $DonationCopyWith<$Res>(_self.donation, (value) {
    return _then(_self.copyWith(donation: value));
  });
}
}


/// Adds pattern-matching-related methods to [StartedDonation].
extension StartedDonationPatterns on StartedDonation {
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
