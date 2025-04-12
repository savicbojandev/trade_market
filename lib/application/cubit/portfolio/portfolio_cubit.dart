import "dart:async";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";

part "portfolio_state.dart";

class PortfolioCubit extends Cubit<PortfolioState> {
  PortfolioCubit({required this.portfolioRepository})
    : super(PortfolioLoadingState()) {
    getPortfolio();

    _portfolioSubscription = portfolioRepository.loadPortfolio.listen((
      portfolio,
    ) {
      emit(PortfolioSuccessState(portfolio: portfolio));
    });
  }

  StreamSubscription? _portfolioSubscription;
  final PortfolioRepository portfolioRepository;

  Future<void> getPortfolio() async {
    final response = await portfolioRepository.getPortfolio();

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

  @override
  Future<void> close() {
    _portfolioSubscription?.cancel();
    portfolioRepository.close();
    return super.close();
  }
}
