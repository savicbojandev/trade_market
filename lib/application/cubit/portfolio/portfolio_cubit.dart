import "dart:async";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/infrastructure/adapters/random_adapter.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

part "portfolio_state.dart";

class PortfolioCubit extends Cubit<PortfolioState> {
  PortfolioCubit({
    required this.portfolioRepository,
    required this.randomAdapter,
  }) : super(PortfolioLoadingState()) {
    getPortfolio();
    _portfolioListener();
  }

  StreamSubscription? _portfolioSubscription;
  final PortfolioRepository portfolioRepository;
  final RandomAdapter randomAdapter;

  String _searchText = "";

  void _portfolioListener() {
    _portfolioSubscription = portfolioRepository.loadPortfolio.listen((
      portfolio,
    ) {
      final updatedPortfolio = randomAdapter.updatePortfolio(portfolio);

      emit(
        PortfolioSuccessState(
          portfolio: updatedPortfolio,
          searchedPortfolio: searchedInput(updatedPortfolio),
        ),
      );
    });
  }

  Future<void> getPortfolio() async {
    final response = await portfolioRepository.getPortfolio();

    response.when(
      (success) {
        final portfolio = success;

        emit(
          PortfolioSuccessState(
            portfolio: portfolio,
            searchedPortfolio: searchedInput(portfolio),
          ),
        );
      },
      (error) {
        emit(
          PortfolioFailureState(
            error,
            portfolio: state.portfolio,
            searchedPortfolio: state.searchedPortfolio,
          ),
        );
      },
    );
  }

  void searchPositions(String text) {
    _searchText = text;
    final searchedInputList = searchedInput(state.portfolio);

    emit(
      state.copyWith(
        portfolio: state.portfolio,
        searchedPortfolio: searchedInputList,
      ),
    );
  }

  PortfolioResponseModel? searchedInput(PortfolioResponseModel? portfolio) =>
      portfolio?.copyWith(
        portfolio: portfolio.portfolio.copyWith(
          positions:
              portfolio.portfolio.positions
                  .where(
                    (position) => position.instrument.ticker
                        .toLowerCase()
                        .contains(_searchText.toLowerCase()),
                  )
                  .toList(),
        ),
      );

  @override
  Future<void> close() {
    _portfolioSubscription?.cancel();
    portfolioRepository.close();
    return super.close();
  }
}
