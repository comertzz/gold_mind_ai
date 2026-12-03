import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency_history_point.freezed.dart';
part 'currency_history_point.g.dart';

@freezed
abstract class CurrencyHistoryPoint with _$CurrencyHistoryPoint {
  const factory CurrencyHistoryPoint({
    required DateTime date,
    required double price,
    @Default(0) double localOffset,
  }) = _CurrencyHistoryPoint;

  const CurrencyHistoryPoint._();

  factory CurrencyHistoryPoint.fromJson(Map<String, dynamic> json) =>
      _$CurrencyHistoryPointFromJson(json);

  double get elazigEstimatedPrice => price + localOffset;
}
