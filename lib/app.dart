import "dart:async";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/application/service_locator.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/presentation/common/theme/lf_theme.dart";
import "package:trade_market/presentation/router/app_router.dart";
import "package:trade_market/presentation/screens/portfolio/portfolio_screen.dart";

Future<void> startApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServiceLocator();

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final dataRepository = getIt<PortfolioRepository>();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => PortfolioCubit(dataRepository: dataRepository),
        ),
      ],
      child: MaterialApp(
        theme: getThemeData(),
        onGenerateRoute: AppRouter.generateRootRoutes,
        debugShowCheckedModeBanner: false,
        initialRoute: PortfolioScreen.routeName,
      ),
    );
  }
}
