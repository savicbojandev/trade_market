import "package:freezed_annotation/freezed_annotation.dart";
import "package:trade_market/domain/models/instrument_model.dart";

part "position_model.g.dart";

@JsonSerializable()
class PositionModel {
  PositionModel({
    required this.quantity,
    required this.averagePrice,
    required this.cost,
    required this.marketValue,
    required this.instrument,
    required this.pnl,
    required this.pnlPercentage,
  });

  final double quantity;
  final double averagePrice;
  final double cost;
  final InstrumentModel instrument;
  final double marketValue;
  final double pnl;
  final double pnlPercentage;

  factory PositionModel.fromJson(Map<String, dynamic> json) =>
      _$PositionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PositionModelToJson(this);

  PositionModel changeLastTradingPrice(double changeValue) =>
      copyWith(instrument: instrument.changeLastTradingPrice(changeValue));

  PositionModel changeMarketValue() =>
      copyWith(marketValue: quantity * instrument.lastTradedPrice);

  PositionModel changePnlValue() =>
      copyWith(pnl: double.parse((marketValue - cost).toStringAsFixed(2)));

  PositionModel changePnlPercentageValue() => copyWith(
    pnlPercentage:
        cost == 0 ? 0 : double.parse(((pnl * 100) / cost).toStringAsFixed(2)),
  );

  PositionModel copyWith({
    double? quantity,
    double? averagePrice,
    double? cost,
    InstrumentModel? instrument,
    double? marketValue,
    double? pnl,
    double? pnlPercentage,
  }) => PositionModel(
    quantity: quantity ?? this.quantity,
    averagePrice: averagePrice ?? this.averagePrice,
    cost: cost ?? this.cost,
    instrument: instrument ?? this.instrument,
    marketValue: marketValue ?? this.marketValue,
    pnl: pnl ?? this.pnl,
    pnlPercentage: pnlPercentage ?? this.pnlPercentage,
  );
}
