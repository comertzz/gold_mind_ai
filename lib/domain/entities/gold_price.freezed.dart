// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gold_price.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoldPrice {

 String get title;// e.g. Gram Altın, Çeyrek Altın
 double get price;// Ana fiyat
 double get localOffset;
/// Create a copy of GoldPrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoldPriceCopyWith<GoldPrice> get copyWith => _$GoldPriceCopyWithImpl<GoldPrice>(this as GoldPrice, _$identity);

  /// Serializes this GoldPrice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoldPrice&&(identical(other.title, title) || other.title == title)&&(identical(other.price, price) || other.price == price)&&(identical(other.localOffset, localOffset) || other.localOffset == localOffset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,price,localOffset);

@override
String toString() {
  return 'GoldPrice(title: $title, price: $price, localOffset: $localOffset)';
}


}

/// @nodoc
abstract mixin class $GoldPriceCopyWith<$Res>  {
  factory $GoldPriceCopyWith(GoldPrice value, $Res Function(GoldPrice) _then) = _$GoldPriceCopyWithImpl;
@useResult
$Res call({
 String title, double price, double localOffset
});




}
/// @nodoc
class _$GoldPriceCopyWithImpl<$Res>
    implements $GoldPriceCopyWith<$Res> {
  _$GoldPriceCopyWithImpl(this._self, this._then);

  final GoldPrice _self;
  final $Res Function(GoldPrice) _then;

/// Create a copy of GoldPrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? price = null,Object? localOffset = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,localOffset: null == localOffset ? _self.localOffset : localOffset // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GoldPrice].
extension GoldPricePatterns on GoldPrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoldPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoldPrice() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoldPrice value)  $default,){
final _that = this;
switch (_that) {
case _GoldPrice():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoldPrice value)?  $default,){
final _that = this;
switch (_that) {
case _GoldPrice() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  double price,  double localOffset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoldPrice() when $default != null:
return $default(_that.title,_that.price,_that.localOffset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  double price,  double localOffset)  $default,) {final _that = this;
switch (_that) {
case _GoldPrice():
return $default(_that.title,_that.price,_that.localOffset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  double price,  double localOffset)?  $default,) {final _that = this;
switch (_that) {
case _GoldPrice() when $default != null:
return $default(_that.title,_that.price,_that.localOffset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoldPrice extends GoldPrice {
  const _GoldPrice({required this.title, required this.price, this.localOffset = 0}): super._();
  factory _GoldPrice.fromJson(Map<String, dynamic> json) => _$GoldPriceFromJson(json);

@override final  String title;
// e.g. Gram Altın, Çeyrek Altın
@override final  double price;
// Ana fiyat
@override@JsonKey() final  double localOffset;

/// Create a copy of GoldPrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoldPriceCopyWith<_GoldPrice> get copyWith => __$GoldPriceCopyWithImpl<_GoldPrice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoldPriceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoldPrice&&(identical(other.title, title) || other.title == title)&&(identical(other.price, price) || other.price == price)&&(identical(other.localOffset, localOffset) || other.localOffset == localOffset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,price,localOffset);

@override
String toString() {
  return 'GoldPrice(title: $title, price: $price, localOffset: $localOffset)';
}


}

/// @nodoc
abstract mixin class _$GoldPriceCopyWith<$Res> implements $GoldPriceCopyWith<$Res> {
  factory _$GoldPriceCopyWith(_GoldPrice value, $Res Function(_GoldPrice) _then) = __$GoldPriceCopyWithImpl;
@override @useResult
$Res call({
 String title, double price, double localOffset
});




}
/// @nodoc
class __$GoldPriceCopyWithImpl<$Res>
    implements _$GoldPriceCopyWith<$Res> {
  __$GoldPriceCopyWithImpl(this._self, this._then);

  final _GoldPrice _self;
  final $Res Function(_GoldPrice) _then;

/// Create a copy of GoldPrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? price = null,Object? localOffset = null,}) {
  return _then(_GoldPrice(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,localOffset: null == localOffset ? _self.localOffset : localOffset // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
