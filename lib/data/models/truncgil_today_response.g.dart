// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truncgil_today_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TruncgilTodayResponse _$TruncgilTodayResponseFromJson(
  Map<String, dynamic> json,
) => TruncgilTodayResponse(
  updateDate: json['Update_Date'] as String,
  gramAltin: TruncgilItemModel.fromJson(
    json['gram-altin'] as Map<String, dynamic>,
  ),
  ceyrekAltin: TruncgilItemModel.fromJson(
    json['ceyrek-altin'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TruncgilTodayResponseToJson(
  TruncgilTodayResponse instance,
) => <String, dynamic>{
  'Update_Date': instance.updateDate,
  'gram-altin': instance.gramAltin,
  'ceyrek-altin': instance.ceyrekAltin,
};
