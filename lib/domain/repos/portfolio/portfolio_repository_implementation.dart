import "dart:async";
import "dart:developer";

import "package:multiple_result/multiple_result.dart";
import "package:trade_market/domain/common/const/domain_const.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/infrastructure/api/api_client.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

class PortfolioRepositoryImplementation extends PortfolioRepository {
  PortfolioRepositoryImplementation() : _apiClient = DioService.ppPublicApi() {
    _listenToPortfolio();
  }

  final DioService _apiClient;

  final StreamController<PortfolioResponseModel> _portfolioUpdated =
      StreamController<PortfolioResponseModel>.broadcast();

  @override
  Stream<PortfolioResponseModel> get loadPortfolio => _portfolioUpdated.stream;

  Future<void> _listenToPortfolio() async {
    Timer.periodic(const Duration(seconds: 100), (_) async {
      final response = await getPortfolio();

      response.when(_portfolioUpdated.add, (error) {
        log("Error: ${error.message}");
      });
    });
  }

  @override
  Future<Result<PortfolioResponseModel, TMError>> getPortfolio() async {
    try {
      final response = await _apiClient.get(DomainConst.getData);

      return await response.when(
        success: (responseModel) {
          try {
            final portfolioModel = PortfolioResponseModel.fromJson(
              responseModel,
            );

            return Result.success(portfolioModel);
          } catch (err) {
            return Error(TMError(message: "Parsing error"));
          }
        },
        message: (message) => Error(TMError(message: message)),
        error: (error) => Error(TMError(message: error.message)),
      );
    } catch (err) {
      return Error(TMError(message: err.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _portfolioUpdated.close();
  }
}
