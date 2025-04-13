import "package:get_it/get_it.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository_implementation.dart";
import "package:trade_market/infrastructure/adapters/random_adapter.dart";

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Register repos
  getIt
    ..registerLazySingleton<PortfolioRepository>(
      PortfolioRepositoryImplementation.new,
    )
    // Register adapters
    ..registerLazySingleton<RandomAdapter>(MobileRandomAdapter.new);
}
