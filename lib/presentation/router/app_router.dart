import "package:flutter/material.dart";

import "package:trade_market/presentation/screens/dashboard/dashboard_screen.dart";
import "package:trade_market/presentation/screens/portfolio/portfolio_screen.dart";

typedef RouteGenerator = Route<void>? Function(RouteSettings);

abstract class AppRouter {
  static Route<void>? generateRootRoutes(RouteSettings settings) {
    switch (settings.name) {
      case DashboardScreen.routeName:
        return _dashboardScreenRoute(settings);
      case PortfolioScreen.routeName:
        return portfolioScreen(settings);
      default:
        return null;
    }
  }

  static MaterialPageRoute<void> _materialPageRoute(
    Widget screenWidget,
    RouteSettings settings,
  ) => MaterialPageRoute<void>(
    settings: settings,
    fullscreenDialog: true,
    builder: (_) => screenWidget,
  );

  static Route<void> _dashboardScreenRoute(RouteSettings settings) =>
      _materialPageRoute(const DashboardScreen(), settings);

  static Route<void> portfolioScreen(RouteSettings settings) =>
      _materialPageRoute(const PortfolioScreen(), settings);
}
