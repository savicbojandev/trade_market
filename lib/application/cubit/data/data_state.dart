part of "data_cubit.dart";

abstract class DataState {
  DataState();
}

class DataInitialState extends DataState {
  DataInitialState();
}

class DataSuccessState extends DataState {
  DataSuccessState();
}

class DataFailureState extends DataState {
  DataFailureState();
}
