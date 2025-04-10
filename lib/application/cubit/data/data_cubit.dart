import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/domain/repos/data/data_repository.dart";

part "data_state.dart";

class DataCubit extends Cubit<DataState> {
  DataCubit({required this.dataRepository}) : super(DataInitialState()) {
    getData();
  }

  final DataRepository dataRepository;

  void getData() {
    dataRepository.getData();
  }
}
