import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/data/data_repository.dart";

part "data_state.dart";

class DataCubit extends Cubit<DataState> {
  DataCubit({required this.dataRepository}) : super(DataInitialState()) {
    getData();
  }

  final DataRepository dataRepository;

  Future<void> getData() async {
    final response = await dataRepository.getData();

    response.when(
      (success) {
        final portfolio = success;

        emit(DataSuccessState(portfolio: portfolio));
      },
      (error) {
        emit(DataFailureState());
      },
    );
  }
}
