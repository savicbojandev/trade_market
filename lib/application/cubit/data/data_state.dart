part of "data_cubit.dart";

abstract class DataState {
  DataState();
}

class DataInitialState extends DataState {
  DataInitialState();
}

class DataSuccessState extends DataState {
  DataSuccessState({required this.portfolio});

  final PortfolioResponseModel portfolio;
}

class DataFailureState extends DataState {
  DataFailureState();
}
