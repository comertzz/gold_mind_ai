// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frankfurter_latest_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FrankfurterLatestResponse _$FrankfurterLatestResponseFromJson(
  Map<String, dynamic> json,
) => FrankfurterLatestResponse(
  amount: (json['amount'] as num).toDouble(),
  base: json['base'] as String,
  date: json['date'] as String,
  rates: (json['rates'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
);

Map<String, dynamic> _$FrankfurterLatestResponseToJson(
  FrankfurterLatestResponse instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'base': instance.base,
  'date': instance.date,
  'rates': instance.rates,
};
