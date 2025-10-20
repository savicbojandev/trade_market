import "dart:async";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/domain/adapters/random_adapter.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/infrastructure/models/td_error.dart"; 

part "portfolio_state.dart";

class PortfolioCubit extends Cubit<PortfolioState> {
  PortfolioCubit({
    required this.portfolioRepository,
    required this.randomAdapter,
  }) : super(const PortfolioLoadingState()) {
    _portfolioListener();
    getPortfolio();
  }

  StreamSubscription<PortfolioResponseModel>? _portfolioSubscription;
  final PortfolioRepository portfolioRepository;
  final RandomAdapter randomAdapter;

  String _searchText = "";

  void _portfolioListener() {
    _portfolioSubscription?.cancel();
    _portfolioSubscription =
        portfolioRepository.loadPortfolio.listen((portfolio) {
      final updated = randomAdapter.updatePortfolio(portfolio);

      if (updated.portfolio.positions.isEmpty) {
        emit(
          PortfolioEmptyState(
            portfolio: updated,
            searchedPortfolio: searchedInput(updated),
          ),
        );
        return;
      }

      emit(
        PortfolioSuccessState(
          portfolio: updated,
          searchedPortfolio: searchedInput(updated),
        ),
      );
    });
  }

  Future<void> getPortfolio() async {
    emit(
      PortfolioLoadingState(
        portfolio: state.portfolio,
        searchedPortfolio: state.searchedPortfolio,
      ),
    );

    final response = await portfolioRepository.getPortfolio();

    response.when(
      (success) {
        final data = success;
        if (data.portfolio.positions.isEmpty) {
          emit(
            PortfolioEmptyState(
              portfolio: data,
              searchedPortfolio: searchedInput(data),
            ),
          );
        } else {
          emit(
            PortfolioSuccessState(
              portfolio: data,
              searchedPortfolio: searchedInput(data),
            ),
          );
        }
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
    final searched = searchedInput(state.portfolio);
    emit(
      state.copyWith(
        portfolio: state.portfolio,
        searchedPortfolio: searched,
      ),
    );
  }

  PortfolioResponseModel? searchedInput(PortfolioResponseModel? portfolio) {
  if (portfolio == null) return null;

  final query = _searchText.trim().toLowerCase();
  if (query.isEmpty) {
    return portfolio.copyWith();
  }

  final filtered = portfolio.portfolio.positions.where((p) {
    final ticker = p.instrument.ticker.toLowerCase();
    final name = p.instrument.name.toLowerCase();
    return ticker.contains(query) || name.contains(query);
  }).toList();

  return portfolio.copyWith(
    portfolio: portfolio.portfolio.copyWith(positions: filtered),
  );
}


  @override
  Future<void> close() async {
    await _portfolioSubscription?.cancel();
    portfolioRepository.close(); 
    await super.close();
  }
}
