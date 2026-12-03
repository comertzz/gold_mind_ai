import 'package:freezed_annotation/freezed_annotation.dart';

part 'gold_price.freezed.dart';
part 'gold_price.g.dart';

@freezed
abstract class GoldPrice with _$GoldPrice {
  const factory GoldPrice({
    required String title, // e.g. Gram Altın, Çeyrek Altın
    required double price, // Ana fiyat
    @Default(0) double localOffset, // Elazığ farkı (ana fiyata eklenir)
  }) = _GoldPrice;

  const GoldPrice._();

  factory GoldPrice.fromJson(Map<String, dynamic> json) => _$GoldPriceFromJson(json);

  double get elazigPrice => price + localOffset;
}

