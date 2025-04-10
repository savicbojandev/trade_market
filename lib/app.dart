import "dart:async";
import "package:flutter/material.dart";
import "package:trade_market/presentation/router/app_router.dart";
import "package:trade_market/presentation/screens/dashboard/dashboard_screen.dart";

Future<void> startApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    onGenerateRoute: AppRouter.generateRootRoutes,
    debugShowCheckedModeBanner: false,
    initialRoute: DashboardScreen.routeName,
  );
}
