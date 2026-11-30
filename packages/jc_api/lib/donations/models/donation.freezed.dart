// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'donation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Donation {


/// Create a copy of Donation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DonationCopyWith<Donation> get copyWith => _$DonationCopyWithImpl<Donation>(this as Donation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Donation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Donation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.isAnonymous, _this.isAnonymous) || other.isAnonymous == _this.isAnonymous)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.cardBrand, _this.cardBrand) || other.cardBrand == _this.cardBrand)&&(identical(other.cardLast4, _this.cardLast4) || other.cardLast4 == _this.cardLast4)&&(identical(other.receiptNumber, _this.receiptNumber) || other.receiptNumber == _this.receiptNumber)&&(identical(other.receiptSentAt, _this.receiptSentAt) || other.receiptSentAt == _this.receiptSentAt)&&(identical(other.donatedAt, _this.donatedAt) || other.donatedAt == _this.donatedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as Donation;
  return Object.hash(runtimeType,_this.id,_this.status,_this.amountMinor,_this.currencyCode,_this.message,_this.isAnonymous,_this.event,_this.cardBrand,_this.cardLast4,_this.receiptNumber,_this.receiptSentAt,_this.donatedAt,_this.createdAt,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as Donation;
  return 'Donation(id: ${_this.id}, status: ${_this.status}, amountMinor: ${_this.amountMinor}, currencyCode: ${_this.currencyCode}, message: ${_this.message}, isAnonymous: ${_this.isAnonymous}, event: ${_this.event}, cardBrand: ${_this.cardBrand}, cardLast4: ${_this.cardLast4}, receiptNumber: ${_this.receiptNumber}, receiptSentAt: ${_this.receiptSentAt}, donatedAt: ${_this.donatedAt}, createdAt: ${_this.createdAt}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $DonationCopyWith<$Res>  {
  factory $DonationCopyWith(Donation value, $Res Function(Donation) _then) = _$DonationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String id,@JsonKey(required: true, disallowNullValue: true, fromJson: Donation._read_status, toJson: Donation._write_status) DonationStatusEnum status,@JsonKey(name: "amount_minor", required: true, disallowNullValue: true, fromJson: Donation._read_amountMinor, toJson: Donation._write_amountMinor) int amountMinor,@JsonKey(name: "currency_code", required: true, disallowNullValue: true) String currencyCode,@JsonKey(required: true, disallowNullValue: true) String message,@JsonKey(name: "is_anonymous", required: true, disallowNullValue: true) bool isAnonymous,@JsonKey(required: true, disallowNullValue: true) EventRef event,@JsonKey(name: "card_brand", required: true, disallowNullValue: true) String cardBrand,@JsonKey(name: "card_last4", required: true, disallowNullValue: true) String cardLast4,@JsonKey(name: "receipt_number", required: true, disallowNullValue: true) String receiptNumber,@JsonKey(name: "receipt_sent_at", required: true, fromJson: Donation._read_receiptSentAt, toJson: Donation._write_receiptSentAt) DateTime? receiptSentAt,@JsonKey(name: "donated_at", required: true, fromJson: Donation._read_donatedAt, toJson: Donation._write_donatedAt) DateTime? donatedAt,@JsonKey(name: "created_at", required: true, disallowNullValue: true, fromJson: Donation._read_createdAt, toJson: Donation._write_createdAt) DateTime createdAt,@JsonKey(readValue: Donation._extras, fromJson: Donation._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});


$EventRefCopyWith<$Res> get event;

}
/// @nodoc
class _$DonationCopyWithImpl<$Res>
    implements $DonationCopyWith<$Res> {
  _$DonationCopyWithImpl(this._self, this._then);

  final Donation _self;
  final $Res Function(Donation) _then;

/// Create a copy of Donation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? amountMinor = null,Object? currencyCode = null,Object? message = null,Object? isAnonymous = null,Object? event = null,Object? cardBrand = null,Object? cardLast4 = null,Object? receiptNumber = null,Object? receiptSentAt = freezed,Object? donatedAt = freezed,Object? createdAt = null,Object? additionalProperties = null,}) {
  return _then(Donation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DonationStatusEnum,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as EventRef,cardBrand: null == cardBrand ? _self.cardBrand : cardBrand // ignore: cast_nullable_to_non_nullable
as String,cardLast4: null == cardLast4 ? _self.cardLast4 : cardLast4 // ignore: cast_nullable_to_non_nullable
as String,receiptNumber: null == receiptNumber ? _self.receiptNumber : receiptNumber // ignore: cast_nullable_to_non_nullable
as String,receiptSentAt: freezed == receiptSentAt ? _self.receiptSentAt : receiptSentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,donatedAt: freezed == donatedAt ? _self.donatedAt : donatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}
/// Create a copy of Donation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventRefCopyWith<$Res> get event {
  
  return $EventRefCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}


/// Adds pattern-matching-related methods to [Donation].
extension DonationPatterns on Donation {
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
