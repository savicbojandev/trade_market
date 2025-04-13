import "package:flutter_test/flutter_test.dart";
import "package:trade_market/domain/models/instrument_model.dart";

void main() {
  group("InstrumentModel", () {
    final instrument = InstrumentModel(
      ticker: "AAPL",
      name: "Apple Inc.",
      exchange: "NASDAQ",
      currency: "USD",
      lastTradedPrice: 150,
    );

    test("should serialize to JSON and deserialize back", () {
      final json = instrument.toJson();
      final deserialized = InstrumentModel.fromJson(json);

      expect(deserialized.ticker, instrument.ticker);
      expect(deserialized.name, instrument.name);
      expect(deserialized.exchange, instrument.exchange);
      expect(deserialized.currency, instrument.currency);
      expect(deserialized.lastTradedPrice, instrument.lastTradedPrice);
    });

    test("copyWith should override specified fields", () {
      final copy = instrument.copyWith(
        ticker: "GOOGL",
        lastTradedPrice: 2800,
      );

      expect(copy.ticker, "GOOGL");
      expect(copy.name, instrument.name);
      expect(copy.exchange, instrument.exchange);
      expect(copy.currency, instrument.currency);
      expect(copy.lastTradedPrice, 2800.0);
    });

    test("changeLastTradingPrice should update the price correctly", () {
      final changed = instrument.changeLastTradingPrice(1.1);

      expect(changed.lastTradedPrice, 165.0);
      expect(changed.ticker, instrument.ticker);
    });
  });
}
