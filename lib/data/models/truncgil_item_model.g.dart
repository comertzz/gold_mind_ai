// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truncgil_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TruncgilItemModel _$TruncgilItemModelFromJson(Map<String, dynamic> json) =>
    TruncgilItemModel(
      buy: json['Alış'] as String,
      sell: json['Satış'] as String,
      change: json['Değişim'] as String,
      type: json['Tür'] as String,
    );

Map<String, dynamic> _$TruncgilItemModelToJson(TruncgilItemModel instance) =>
    <String, dynamic>{
      'Alış': instance.buy,
      'Satış': instance.sell,
      'Değişim': instance.change,
      'Tür': instance.type,
    };
