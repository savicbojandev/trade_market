import "dart:async";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/data/data_cubit.dart";
import "package:trade_market/presentation/router/app_router.dart";
import "package:trade_market/presentation/screens/dashboard/dashboard_screen.dart";

Future<void> startApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [BlocProvider(create: (_) => DataCubit())],
    child: const MaterialApp(
      onGenerateRoute: AppRouter.generateRootRoutes,
      debugShowCheckedModeBanner: false,
      initialRoute: DashboardScreen.routeName,
    ),
  );
}
