import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";

part "portfolio_state.dart";

class PortfolioCubit extends Cubit<PortfolioState> {
  PortfolioCubit({required this.dataRepository})
    : super(PortfolioLoadingState()) {
    getPortfolio();
  }

  final PortfolioRepository dataRepository;

  Future<void> getPortfolio() async {
    final response = await dataRepository.getPortfolio();

    response.when(
      (success) {
        final portfolio = success;

        emit(PortfolioSuccessState(portfolio: portfolio));
      },
      (error) {
        emit(PortfolioFailureState(portfolio: state.portfolio));
      },
    );
  }
}
