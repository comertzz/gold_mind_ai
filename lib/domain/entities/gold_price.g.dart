// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gold_price.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GoldPrice _$GoldPriceFromJson(Map<String, dynamic> json) => _GoldPrice(
  title: json['title'] as String,
  price: (json['price'] as num).toDouble(),
  localOffset: (json['localOffset'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$GoldPriceToJson(_GoldPrice instance) =>
    <String, dynamic>{
      'title': instance.title,
      'price': instance.price,
      'localOffset': instance.localOffset,
    };
