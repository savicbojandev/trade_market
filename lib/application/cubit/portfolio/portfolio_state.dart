part of "portfolio_cubit.dart";

abstract class PortfolioState {
  PortfolioState();
}

class PortfolioLoadingState extends PortfolioState {
  PortfolioLoadingState();
}

class PortfolioSuccessState extends PortfolioState {
  PortfolioSuccessState({required this.portfolio});

  final PortfolioResponseModel portfolio;
}

class PortfolioFailureState extends PortfolioState {
  PortfolioFailureState();
}
