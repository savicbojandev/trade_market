import "package:flutter/material.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/balance_card.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/filter_button.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/portfolio_text.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/stock_list.dart";

class PortfolioBody extends StatefulWidget {
  const PortfolioBody({super.key});

  @override
  State<PortfolioBody> createState() => _PortfolioBodyState();
}

class _PortfolioBodyState extends State<PortfolioBody> {
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PortfolioText(),
          const SizedBox(height: 24),
          const Center(child: BalanceCard()),
          const SizedBox(height: 20),
          FilterButton(
            onTap: () {
              print("Filter tapped!");
            },
          ),
          const SizedBox(height: 20),
          const Expanded(child: StockList()),
        ],
      ),
    ),
  );

}
