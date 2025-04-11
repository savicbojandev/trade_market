import "package:freezed_annotation/freezed_annotation.dart";
import "package:trade_market/domain/models/position_model.dart";

part "positions_model.g.dart";

@JsonSerializable()
class PositionsModel {
  PositionsModel({required this.positions});

  factory PositionsModel.fromJson(Map<String, dynamic> json) =>
      _$PositionsModelFromJson(json);

  final List<PositionModel> positions;

  Map<String, dynamic> toJson() => _$PositionsModelToJson(this);

  PositionsModel copyWith({List<PositionModel>? positions}) =>
      PositionsModel(positions: positions ?? this.positions);
}
