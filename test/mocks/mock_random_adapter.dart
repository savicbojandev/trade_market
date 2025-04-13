import "package:mocktail/mocktail.dart";
import "package:trade_market/domain/adapters/random_adapter.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";

class MockRandomAdapter extends Mock implements RandomAdapter {
  double changeLastTradedPrice() => 1.05;

  @override
  PortfolioResponseModel updatePortfolio(PortfolioResponseModel portfolio) {
    final changeValue = changeLastTradedPrice();
    var updatedPortfolio = portfolio.portfolio.changeLastTradingPrice(
      changeValue,
    );

    updatedPortfolio = updatedPortfolio.changeMarketValue();

    updatedPortfolio = updatedPortfolio.changePnlValue();

    updatedPortfolio = updatedPortfolio.changePnlPercentageValue();

    updatedPortfolio = updatedPortfolio.changeBalanceValues();

    return portfolio.copyWith(portfolio: updatedPortfolio);
  }
}
