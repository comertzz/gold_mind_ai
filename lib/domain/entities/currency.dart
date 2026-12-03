import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency.freezed.dart';
part 'currency.g.dart';

@freezed
abstract class Currency with _$Currency {
  const factory Currency({
    required String code, // e.g. USD, EUR
    required String name, // e.g. Dolar, Euro
    required double price, // Ana fiyat
    @Default(0) double localOffset, // Elazığ farkı (ana fiyata eklenir)
  }) = _Currency;

  const Currency._();

  factory Currency.fromJson(Map<String, dynamic> json) => _$CurrencyFromJson(json);

  double get elazigPrice => price + localOffset;
}

