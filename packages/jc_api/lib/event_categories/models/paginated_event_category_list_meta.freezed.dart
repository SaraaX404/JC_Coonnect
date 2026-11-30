// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_event_category_list_meta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedEventCategoryListMeta {


/// Create a copy of PaginatedEventCategoryListMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedEventCategoryListMetaCopyWith<PaginatedEventCategoryListMeta> get copyWith => _$PaginatedEventCategoryListMetaCopyWithImpl<PaginatedEventCategoryListMeta>(this as PaginatedEventCategoryListMeta, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginatedEventCategoryListMeta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedEventCategoryListMeta&&(identical(other.next, _this.next) || other.next == _this.next)&&(identical(other.previous, _this.previous) || other.previous == _this.previous)&&const DeepCollectionEquality().equals(other.counts, _this.counts)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.additionalProperties, _this.additionalProperties));
}


@override
int get hashCode {
  final _this = this as PaginatedEventCategoryListMeta;
  return Object.hash(runtimeType,_this.next,_this.previous,const DeepCollectionEquality().hash(_this.counts),_this.total,const DeepCollectionEquality().hash(_this.additionalProperties));
}

@override
String toString() {
  final _this = this as PaginatedEventCategoryListMeta;
  return 'PaginatedEventCategoryListMeta(next: ${_this.next}, previous: ${_this.previous}, counts: ${_this.counts}, total: ${_this.total}, additionalProperties: ${_this.additionalProperties})';
}


}

/// @nodoc
abstract mixin class $PaginatedEventCategoryListMetaCopyWith<$Res>  {
  factory $PaginatedEventCategoryListMetaCopyWith(PaginatedEventCategoryListMeta value, $Res Function(PaginatedEventCategoryListMeta) _then) = _$PaginatedEventCategoryListMetaCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? next,@JsonKey(includeIfNull: false) String? previous,@JsonKey(disallowNullValue: true, includeIfNull: false, fromJson: PaginatedEventCategoryListMeta._read_counts, toJson: PaginatedEventCategoryListMeta._write_counts) Map<String, int>? counts,@JsonKey(disallowNullValue: true, includeIfNull: false, fromJson: PaginatedEventCategoryListMeta._read_total, toJson: PaginatedEventCategoryListMeta._write_total) int? total,@JsonKey(readValue: PaginatedEventCategoryListMeta._extras, fromJson: PaginatedEventCategoryListMeta._readExtras, includeToJson: false) Map<String, Object?> additionalProperties
});




}
/// @nodoc
class _$PaginatedEventCategoryListMetaCopyWithImpl<$Res>
    implements $PaginatedEventCategoryListMetaCopyWith<$Res> {
  _$PaginatedEventCategoryListMetaCopyWithImpl(this._self, this._then);

  final PaginatedEventCategoryListMeta _self;
  final $Res Function(PaginatedEventCategoryListMeta) _then;

/// Create a copy of PaginatedEventCategoryListMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? next = freezed,Object? previous = freezed,Object? counts = freezed,Object? total = freezed,Object? additionalProperties = null,}) {
  return _then(PaginatedEventCategoryListMeta(
next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as String?,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,additionalProperties: null == additionalProperties ? _self.additionalProperties : additionalProperties // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedEventCategoryListMeta].
extension PaginatedEventCategoryListMetaPatterns on PaginatedEventCategoryListMeta {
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
