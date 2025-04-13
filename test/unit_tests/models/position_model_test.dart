import "package:flutter_test/flutter_test.dart";
import "package:trade_market/domain/models/instrument_model.dart";
import "package:trade_market/domain/models/position_model.dart";

void main() {
  group("PositionModel", () {
    final instrument = InstrumentModel(
      ticker: "AAPL",
      name: "Apple Inc.",
      exchange: "NASDAQ",
      currency: "USD",
      lastTradedPrice: 150,
    );

    final position = PositionModel(
      quantity: 10,
      averagePrice: 145,
      cost: 1450,
      instrument: instrument,
      marketValue: 1500,
      pnl: 50,
      pnlPercentage: 3.45,
    );

    test("copyWith should override specified fields", () {
      final copy = position.copyWith(quantity: 20, pnl: 100);

      expect(copy.quantity, 20.0);
      expect(copy.pnl, 100.0);
      expect(copy.averagePrice, position.averagePrice);
      expect(copy.instrument, position.instrument);
    });

    test("changeLastTradingPrice should update instrument price correctly", () {
      final changed = position.changeLastTradingPrice(1.1);

      expect(changed.instrument.lastTradedPrice, 165.0);
      expect(changed.instrument.ticker, position.instrument.ticker);
    });

    test("changeMarketValue should reflect correct value", () {
      final updatedInstrument = instrument.copyWith(lastTradedPrice: 160);
      final updatedPosition = position.copyWith(instrument: updatedInstrument);
      final changed = updatedPosition.changeMarketValue();

      expect(changed.marketValue, 1600.0);
    });

    test("changePnlValue should reflect correct PnL", () {
      final updated = position.copyWith(marketValue: 1600, cost: 1450);
      final changed = updated.changePnlValue();

      expect(changed.pnl, 150.0);
    });

    test("changePnlPercentageValue should reflect correct percentage", () {
      final updated = position.copyWith(pnl: 150, cost: 1500);
      final changed = updated.changePnlPercentageValue();

      expect(changed.pnlPercentage, 10.0);
    });

    test("changePnlPercentageValue should return 0 when cost is 0", () {
      final updated = position.copyWith(cost: 0, pnl: 150);
      final changed = updated.changePnlPercentageValue();

      expect(changed.pnlPercentage, 0.0);
    });
  });
}
