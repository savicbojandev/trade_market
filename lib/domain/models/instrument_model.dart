import "package:freezed_annotation/freezed_annotation.dart";

part "instrument_model.g.dart";

@JsonSerializable()
class InstrumentModel {
  InstrumentModel({
    required this.ticker,
    required this.name,
    required this.exchange,
    required this.currency,
    required this.lastTradedPrice,
  });

  factory InstrumentModel.fromJson(Map<String, dynamic> json) =>
      _$InstrumentModelFromJson(json);

  final String ticker;
  final String name;
  final String exchange;
  final String currency;
  final double lastTradedPrice;

  Map<String, dynamic> toJson() => _$InstrumentModelToJson(this);

  InstrumentModel changeLastTradingPrice(double changeValue) =>
      copyWith(lastTradedPrice: lastTradedPrice * changeValue);

  InstrumentModel copyWith({
    String? ticker,
    String? name,
    String? exchange,
    String? currency,
    double? lastTradedPrice,
  }) => InstrumentModel(
    ticker: ticker ?? this.ticker,
    name: name ?? this.name,
    exchange: exchange ?? this.exchange,
    currency: currency ?? this.currency,
    lastTradedPrice: lastTradedPrice ?? this.lastTradedPrice,
  );
}
