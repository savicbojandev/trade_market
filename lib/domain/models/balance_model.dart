import "package:freezed_annotation/freezed_annotation.dart";

part "balance_model.g.dart";

@JsonSerializable()
class BalanceModel {
  BalanceModel({
    required this.netValue,
    required this.pnl,
    required this.pnlPercentage,
  });

  factory BalanceModel.fromJson(Map<String, dynamic> json) =>
      _$BalanceModelFromJson(json);

  final double netValue;
  final double pnl;
  final double pnlPercentage;

  Map<String, dynamic> toJson() => _$BalanceModelToJson(this);

  BalanceModel copyWith({
    double? netValue,
    double? pnl,
    double? pnlPercentage,
  }) => BalanceModel(
    netValue: netValue ?? this.netValue,
    pnl: pnl ?? this.pnl,
    pnlPercentage: pnlPercentage ?? this.pnlPercentage,
  );
}
