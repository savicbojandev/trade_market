import "package:get_it/get_it.dart";
import "package:trade_market/domain/repos/data/data_repository.dart";
import "package:trade_market/domain/repos/data/data_repository_implementation.dart";

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Register adapters
  getIt.registerLazySingleton<DataRepository>(DataRepositoryImplementation.new);
}
