part of "portfolio_cubit.dart";

abstract class PortfolioState {
  PortfolioState({this.portfolio});

  final PortfolioResponseModel? portfolio;
}

class PortfolioLoadingState extends PortfolioState {
  PortfolioLoadingState({super.portfolio});
}

class PortfolioSuccessState extends PortfolioState {
  PortfolioSuccessState({required super.portfolio});
}

class PortfolioFailureState extends PortfolioState {
  PortfolioFailureState({required super.portfolio});
}
