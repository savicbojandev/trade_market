import "dart:async";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/data/data_cubit.dart";
import "package:trade_market/domain/repos/data/data_repository.dart";
import "package:trade_market/presentation/router/app_router.dart";
import "package:trade_market/presentation/screens/portfolio/portfolio_screen.dart";

Future<void> startApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final dataRepo = DataRepository();

    return MultiRepositoryProvider(
      providers: [RepositoryProvider(create: (context) => dataRepo)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => DataCubit(dataRepository: dataRepo)),
        ],
        child: const MaterialApp(
          onGenerateRoute: AppRouter.generateRootRoutes,
          debugShowCheckedModeBanner: false,
          initialRoute: PortfolioScreen.routeName,
        ),
      ),
    );
  }
}
