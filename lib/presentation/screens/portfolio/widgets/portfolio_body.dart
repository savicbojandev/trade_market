import "package:flutter/material.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_text.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_textstyle.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/balance_card.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/filter_button.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/stock_list.dart";

class PortfolioBody extends StatelessWidget {
  const PortfolioBody({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TMText(
            "Portfolio",
            style: TMTextStyle.px36,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 24),
          const BalanceCard(),
          const SizedBox(height: 20),
          FilterButton(onTap: () {}),
          const SizedBox(height: 20),
          const Expanded(child: StockList()),
        ],
      ),
    ),
  );
}
