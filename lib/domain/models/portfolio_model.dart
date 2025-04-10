import "package:freezed_annotation/freezed_annotation.dart";
import "package:trade_market/domain/models/balance_model.dart";

part "portfolio_model.g.dart";

@JsonSerializable()
class PortfolioModel {
  PortfolioModel({required this.balance});

  factory PortfolioModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioModelFromJson(json);

  final BalanceModel balance;

  Map<String, dynamic> toJson() => _$PortfolioModelToJson(this);

  PortfolioModel copyWith({BalanceModel? balance}) =>
      PortfolioModel(balance: balance ?? this.balance);
}
