import "package:flutter/material.dart";
import "package:trade_market/presentation/screens/dashboard/widgets/dashboard_body.dart";

class DashboardScreen extends StatelessWidget {
  static const String routeName = "/dashboardScreen";

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(body: DashboardBody());
}
