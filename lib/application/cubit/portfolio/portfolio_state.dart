part of "portfolio_cubit.dart";

abstract class PortfolioState {
  PortfolioState({this.portfolio, this.searchedPortfolio});

  final PortfolioResponseModel? portfolio;
  final PortfolioResponseModel? searchedPortfolio;

  PortfolioState copyWith({
    PortfolioResponseModel? portfolio,
    PortfolioResponseModel? searchedPortfolio,
  });
}

class PortfolioLoadingState extends PortfolioState {
  PortfolioLoadingState({super.portfolio, super.searchedPortfolio});

  @override
  PortfolioLoadingState copyWith({
    PortfolioResponseModel? portfolio,
    PortfolioResponseModel? searchedPortfolio,
  }) => PortfolioLoadingState(
    portfolio: portfolio ?? this.portfolio,
    searchedPortfolio: searchedPortfolio ?? this.searchedPortfolio,
  );
}

class PortfolioSuccessState extends PortfolioState {
  PortfolioSuccessState({required super.portfolio, super.searchedPortfolio});

  @override
  PortfolioSuccessState copyWith({
    PortfolioResponseModel? portfolio,
    PortfolioResponseModel? searchedPortfolio,
  }) => PortfolioSuccessState(
    portfolio: portfolio ?? this.portfolio,
    searchedPortfolio: searchedPortfolio ?? this.searchedPortfolio,
  );
}

class PortfolioFailureState extends PortfolioState {
  PortfolioFailureState(
    this.error, {
    required super.portfolio,
    super.searchedPortfolio,
  });

  final TMError error;

  @override
  PortfolioFailureState copyWith({
    PortfolioResponseModel? portfolio,
    PortfolioResponseModel? searchedPortfolio,
  }) => PortfolioFailureState(
    error,
    portfolio: portfolio ?? this.portfolio,
    searchedPortfolio: searchedPortfolio ?? this.searchedPortfolio,
  );
}
