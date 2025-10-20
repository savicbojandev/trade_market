import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/application/service_locator.dart";
import "package:trade_market/domain/adapters/random_adapter.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/l10n/app_localizations.dart";
import "package:trade_market/presentation/common/theme/tm_theme.dart";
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
    final portfolioRepository = getIt<PortfolioRepository>();
    final randomAdapter = getIt<RandomAdapter>();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => PortfolioCubit(
            portfolioRepository: portfolioRepository,
            randomAdapter: randomAdapter,
          ),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,

        theme: getThemeData(),
        onGenerateRoute: AppRouter.generateRootRoutes,
        debugShowCheckedModeBanner: false,
        initialRoute: PortfolioScreen.routeName,
      ),
    );
  }
}
