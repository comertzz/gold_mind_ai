import 'package:json_annotation/json_annotation.dart';

part 'frankfurter_latest_response.g.dart';

@JsonSerializable()
class FrankfurterLatestResponse {
  final double amount;
  final String base;
  final String date;
  final Map<String, double> rates;

  const FrankfurterLatestResponse({
    required this.amount,
    required this.base,
    required this.date,
    required this.rates,
  });

  factory FrankfurterLatestResponse.fromJson(Map<String, dynamic> json) =>
      _$FrankfurterLatestResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FrankfurterLatestResponseToJson(this);
}

