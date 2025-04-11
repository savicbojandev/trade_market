import "package:flutter/material.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/portfolio_body.dart";

class PortfolioScreen extends StatelessWidget {
  static const String routeName = "/portfolioScreen";

  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(body: PortfolioBody());
}
