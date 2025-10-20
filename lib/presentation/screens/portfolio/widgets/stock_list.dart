import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/stock_item.dart";

class StockList extends StatelessWidget {
  const StockList({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<PortfolioCubit, PortfolioState>(
        builder: (context, state) {
          final positions =
              state.searchedPortfolio?.portfolio.positions ?? [];

          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: positions.length,
            separatorBuilder: (_, __) => const Divider(height: 30),
            itemBuilder: (context, index) {
              final position = positions[index];

              return StockItem(
                symbol: position.instrument.ticker,
                company: position.instrument.name,
                price: position.instrument.lastTradedPrice.toStringAsFixed(2),
                change: position.instrument.currency, // ostavljeno po tvom UI
                amount: position.marketValue.toStringAsFixed(2),
                quantity: position.quantity,
                pnl: position.pnl,
                pnlPercentage: position.pnlPercentage,
              );
            },
          );
        },
      );
}
