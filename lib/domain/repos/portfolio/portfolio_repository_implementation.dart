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
    _startPolling();
  }

  final DioService _apiClient;

  final _portfolioUpdated =
      StreamController<PortfolioResponseModel>.broadcast();

  Timer? _pollTimer;

  @override
  Stream<PortfolioResponseModel> get loadPortfolio => _portfolioUpdated.stream;

  void _startPolling() {
    // Bezbedno pokretanje (ako postoji stari timer, ugasi ga)
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 100), (_) async {
      final response = await getPortfolio();
      response.when(
        (data) {
          // Bezbedan add: ako je zatvoreno, ne radi ništa
          if (!_portfolioUpdated.isClosed) {
            _portfolioUpdated.add(data);
          }
        },
        (error) => log("Portfolio poll error: ${error.message}"),
      );
    });
  }

  @override
  Future<Result<PortfolioResponseModel, TMError>> getPortfolio() async {
    try {
      final response = await _apiClient.get(DomainConst.getData);

      return await response.when(
        success: (json) {
          try {
            final portfolio = PortfolioResponseModel.fromJson(json);
            return Success(portfolio); // multiple_result
          } catch (e) {
            return Error(TMError(message: "Parsing error: $e"));
          }
        },
        message: (message) => Error(TMError(message: message)),
        error: (err) => Error(TMError(message: err.message)),
      );
    } catch (e) {
      return Error(TMError(message: e.toString()));
    }
  }

  @override
  void close() {
    // Ugasi timer i zatvori stream
    _pollTimer?.cancel();
    _pollTimer = null;
    // Ako je već zatvoren, ignore
    if (!_portfolioUpdated.isClosed) {
      _portfolioUpdated.close();
    }
  }
}
