// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'start_donation_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StartDonationRequest {


/// Create a copy of StartDonationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartDonationRequestCopyWith<StartDonationRequest> get copyWith => _$StartDonationRequestCopyWithImpl<StartDonationRequest>(this as StartDonationRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StartDonationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartDonationRequest&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.isAnonymous, _this.isAnonymous) || other.isAnonymous == _this.isAnonymous)&&(identical(other.idempotencyKey, _this.idempotencyKey) || other.idempotencyKey == _this.idempotencyKey)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as StartDonationRequest;
  return Object.hash(runtimeType,_this.amountMinor,_this.message,_this.isAnonymous,_this.idempotencyKey,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as StartDonationRequest;
  return 'StartDonationRequest(amountMinor: ${_this.amountMinor}, message: ${_this.message}, isAnonymous: ${_this.isAnonymous}, idempotencyKey: ${_this.idempotencyKey}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $StartDonationRequestCopyWith<$Res>  {
  factory $StartDonationRequestCopyWith(StartDonationRequest value, $Res Function(StartDonationRequest) _then) = _$StartDonationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "amount_minor", required: true, disallowNullValue: true, fromJson: StartDonationRequest._read_amountMinor, toJson: StartDonationRequest._write_amountMinor) int amountMinor,@JsonKey(disallowNullValue: true, includeIfNull: false) String? message,@JsonKey(name: "is_anonymous", disallowNullValue: true, readValue: StartDonationRequest._presentValue, fromJson: StartDonationRequest._read_isAnonymous, toJson: StartDonationRequest._write_isAnonymous) bool isAnonymous,@JsonKey(name: "idempotency_key", required: true, disallowNullValue: true) String idempotencyKey,@JsonKey(readValue: StartDonationRequest._extras, fromJson: StartDonationRequest._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$StartDonationRequestCopyWithImpl<$Res>
    implements $StartDonationRequestCopyWith<$Res> {
  _$StartDonationRequestCopyWithImpl(this._self, this._then);

  final StartDonationRequest _self;
  final $Res Function(StartDonationRequest) _then;

/// Create a copy of StartDonationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amountMinor = null,Object? message = freezed,Object? isAnonymous = null,Object? idempotencyKey = null,Object? additionalProperties = null,}) {
  return _then(StartDonationRequest(
amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [StartDonationRequest].
extension StartDonationRequestPatterns on StartDonationRequest {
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
