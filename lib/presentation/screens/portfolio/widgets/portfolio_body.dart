import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/core/extensions/context_loc.dart";
import "package:trade_market/presentation/common/theme/tm_theme.dart";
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
              // "Portfolio"
              TMText(
                context.loc.portfolio_title,
                style: TMTextStyle.px36,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 24),
              const BalanceCard(),
              const SizedBox(height: 20),
              FilterButton(onTap: () {}),
              const SizedBox(height: 20),
              Expanded(
                child: BlocBuilder<PortfolioCubit, PortfolioState>(
                  builder: (context, state) {
                    if (state is PortfolioFailureState) {
                      return _FailureView(
                        message: state.error.message,
                        onRetry: () =>
                            context.read<PortfolioCubit>().getPortfolio(),
                      );
                    }

                    if (state is PortfolioEmptyState) {
                      return _EmptyView(
                        onRefresh: () =>
                            context.read<PortfolioCubit>().getPortfolio(),
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () =>
                          context.read<PortfolioCubit>().getPortfolio(),
                      child: const StockList(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.onRefresh});
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TMText(
              context.loc.no_positions_title, 
              style: TMTextStyle.px22,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: onRefresh,
              child: Text(context.loc.action_refresh), 
            ),
          ],
        ),
      );
}

class _FailureView extends StatelessWidget {
  const _FailureView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TMText(
                context.loc.error_with_message(message),
                style: TMTextStyle.px16,
                color: TMTheme.black,
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: onRetry,
                child: Text(context.loc.action_try_again), 
              ),
            ],
          ),
        ),
      );
}
