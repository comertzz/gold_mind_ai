import 'package:json_annotation/json_annotation.dart';

part 'truncgil_item_model.g.dart';

@JsonSerializable()
class TruncgilItemModel {
  @JsonKey(name: 'Alış')
  final String buy;

  @JsonKey(name: 'Satış')
  final String sell;

  @JsonKey(name: 'Değişim')
  final String change;

  @JsonKey(name: 'Tür')
  final String type;

  const TruncgilItemModel({
    required this.buy,
    required this.sell,
    required this.change,
    required this.type,
  });

  factory TruncgilItemModel.fromJson(Map<String, dynamic> json) =>
      _$TruncgilItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$TruncgilItemModelToJson(this);
}

