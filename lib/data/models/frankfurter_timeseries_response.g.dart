// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frankfurter_timeseries_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FrankfurterTimeSeriesResponse _$FrankfurterTimeSeriesResponseFromJson(
  Map<String, dynamic> json,
) => FrankfurterTimeSeriesResponse(
  amount: (json['amount'] as num).toDouble(),
  base: json['base'] as String,
  startDate: json['start_date'] as String,
  endDate: json['end_date'] as String,
  rates: FrankfurterTimeSeriesResponse._ratesFromJson(
    json['rates'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$FrankfurterTimeSeriesResponseToJson(
  FrankfurterTimeSeriesResponse instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'base': instance.base,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
  'rates': FrankfurterTimeSeriesResponse._ratesToJson(instance.rates),
};
