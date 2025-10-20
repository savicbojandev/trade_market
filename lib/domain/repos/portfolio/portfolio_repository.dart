import "dart:async";
import "package:multiple_result/multiple_result.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

abstract class PortfolioRepository {
  Stream<PortfolioResponseModel> get loadPortfolio;

  Future<Result<PortfolioResponseModel, TMError>> getPortfolio();

  void close();
}
