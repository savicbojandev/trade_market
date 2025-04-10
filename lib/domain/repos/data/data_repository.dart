import "dart:developer";

import "package:multiple_result/multiple_result.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/infrastructure/api/api_client.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

class DataRepository {
  DataRepository() : _apiClient = DioService.ppPublicApi();

  final DioService _apiClient;

  Future<Result<PortfolioResponseModel, TMError>> getData() async {
    final response = await _apiClient.get("c/60b7-70a6-4ee3-bae8");

    return await response.when(
      success: (responseModel) {
        log("responseModel: $responseModel");

        final portfolioModel = PortfolioResponseModel.fromJson(responseModel);

        return Result.success(portfolioModel);
      },
      message: (message) => Error(TMError(message: message)),
      error: (error) => Error(TMError(message: error.message)),
    );
  }
}
