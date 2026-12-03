// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Currency _$CurrencyFromJson(Map<String, dynamic> json) => _Currency(
  code: json['code'] as String,
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  localOffset: (json['localOffset'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$CurrencyToJson(_Currency instance) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'price': instance.price,
  'localOffset': instance.localOffset,
};
