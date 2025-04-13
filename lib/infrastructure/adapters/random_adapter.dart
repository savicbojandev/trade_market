import "dart:math";

import "package:trade_market/domain/models/portfolio_response_model.dart";

abstract class RandomAdapter {
  PortfolioResponseModel updateInstrumentsInPortfolio(
    PortfolioResponseModel portfolio,
  );
}

class MobileRandomAdapter implements RandomAdapter {
  double changeLastTradedPrice() {
    final random = Random();

    final randomPercentage = (random.nextDouble() * 0.2) - 0.1;

    return 1 + randomPercentage;
  }

  @override
  PortfolioResponseModel updateInstrumentsInPortfolio(
    PortfolioResponseModel portfolio,
  ) {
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
