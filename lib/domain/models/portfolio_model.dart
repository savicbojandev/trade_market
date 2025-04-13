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

  PortfolioModel copyWith({
    BalanceModel? balance,
    List<PositionModel>? positions,
  }) => PortfolioModel(
    balance: balance ?? this.balance,
    positions: positions ?? this.positions,
  );

  /// Applies a change to the last trading price of all positions
  PortfolioModel changeLastTradingPrice(double changeValue) =>
      _mapPositions((position) => position.changeLastTradingPrice(changeValue));

  /// Recalculates the market value for each position
  PortfolioModel changeMarketValue() =>
      _mapPositions((position) => position.changeMarketValue());

  /// Recalculates the PnL value for each position
  PortfolioModel changePnlValue() =>
      _mapPositions((position) => position.changePnlValue());

  /// Recalculates the PnL percentage for each position
  PortfolioModel changePnlPercentageValue() =>
      _mapPositions((position) => position.changePnlPercentageValue());

  /// Recalculates the balance based on current positions
  PortfolioModel changeBalanceValues() {
    final totalPnl = _sumBy((p) => p.pnl);
    final totalCost = _sumBy((p) => p.cost);
    final netValue = _sumBy((p) => p.marketValue);
    final pnlPercentage = totalCost != 0 ? (totalPnl * 100) / totalCost : 0.0;

    return copyWith(
      balance: balance.copyWith(
        netValue: netValue,
        pnl: totalPnl,
        pnlPercentage: pnlPercentage,
      ),
    );
  }

  PortfolioModel _mapPositions(PositionModel Function(PositionModel) fn) =>
      copyWith(positions: positions.map(fn).toList());

  double _sumBy(double Function(PositionModel) selector) =>
      positions.fold(0, (sum, p) => sum + selector(p));
}
