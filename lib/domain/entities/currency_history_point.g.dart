// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_history_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CurrencyHistoryPoint _$CurrencyHistoryPointFromJson(
  Map<String, dynamic> json,
) => _CurrencyHistoryPoint(
  date: DateTime.parse(json['date'] as String),
  price: (json['price'] as num).toDouble(),
  localOffset: (json['localOffset'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$CurrencyHistoryPointToJson(
  _CurrencyHistoryPoint instance,
) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'price': instance.price,
  'localOffset': instance.localOffset,
};
