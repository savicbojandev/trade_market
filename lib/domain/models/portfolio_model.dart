import "package:freezed_annotation/freezed_annotation.dart";
import "package:trade_market/domain/models/balance_model.dart";
import "package:trade_market/domain/models/position_model.dart";

part "portfolio_model.g.dart";

@JsonSerializable()
class PortfolioModel {
  PortfolioModel({required this.balance, required this.positions});

  factory PortfolioModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioModelFromJson(json);

  final BalanceModel balance;
  final List<PositionModel> positions;

  Map<String, dynamic> toJson() => _$PortfolioModelToJson(this);

  PortfolioModel copyWith({BalanceModel? balance, List<PositionModel>? positions}) =>
      PortfolioModel(
        balance: balance ?? this.balance,
        positions: positions ?? this.positions,
      );
}
