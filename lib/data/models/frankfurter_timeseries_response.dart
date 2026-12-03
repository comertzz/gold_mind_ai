import 'package:json_annotation/json_annotation.dart';

part 'frankfurter_timeseries_response.g.dart';

@JsonSerializable()
class FrankfurterTimeSeriesResponse {
  final double amount;
  final String base;

  @JsonKey(name: 'start_date')
  final String startDate;

  @JsonKey(name: 'end_date')
  final String endDate;

  @JsonKey(fromJson: _ratesFromJson, toJson: _ratesToJson)
  final Map<String, Map<String, double>> rates;

  const FrankfurterTimeSeriesResponse({
    required this.amount,
    required this.base,
    required this.startDate,
    required this.endDate,
    required this.rates,
  });

  factory FrankfurterTimeSeriesResponse.fromJson(Map<String, dynamic> json) =>
      _$FrankfurterTimeSeriesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FrankfurterTimeSeriesResponseToJson(this);

  static Map<String, Map<String, double>> _ratesFromJson(
    Map<String, dynamic> json,
  ) {
    return json.map(
      (date, value) => MapEntry(
        date,
        (value as Map<String, dynamic>).map(
          (symbol, rate) => MapEntry(symbol, (rate as num).toDouble()),
        ),
      ),
    );
  }

  static Map<String, dynamic> _ratesToJson(
    Map<String, Map<String, double>> rates,
  ) {
    return rates.map((k, v) => MapEntry(k, v));
  }
}

