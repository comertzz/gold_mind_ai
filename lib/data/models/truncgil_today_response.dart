import 'package:json_annotation/json_annotation.dart';

import 'truncgil_item_model.dart';

part 'truncgil_today_response.g.dart';

@JsonSerializable()
class TruncgilTodayResponse {
  @JsonKey(name: 'Update_Date')
  final String updateDate;

  @JsonKey(name: 'gram-altin')
  final TruncgilItemModel gramAltin;

  @JsonKey(name: 'ceyrek-altin')
  final TruncgilItemModel ceyrekAltin;

  const TruncgilTodayResponse({
    required this.updateDate,
    required this.gramAltin,
    required this.ceyrekAltin,
  });

  factory TruncgilTodayResponse.fromJson(Map<String, dynamic> json) =>
      _$TruncgilTodayResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TruncgilTodayResponseToJson(this);
}

