import 'package:flutter/material.dart';
import "package:trade_market/presentation/screens/portfolio/widgets/portfolio_body.dart";

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  static const String routeName = "/portfolioScreen";
  @override
  Widget build(BuildContext context) => const Scaffold(body: PortfolioBody());
}
