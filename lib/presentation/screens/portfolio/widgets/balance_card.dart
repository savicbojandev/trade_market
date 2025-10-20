import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/core/extensions/context_loc.dart";
import "package:trade_market/presentation/common/theme/tm_theme.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_text.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_textstyle.dart";

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: TMTheme.itemColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: BlocBuilder<PortfolioCubit, PortfolioState>(
          builder: (context, state) {
            final balance = state.portfolio?.portfolio.balance;

            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TMText(
                  context.loc.balance_title,
                  style: TMTextStyle.px26,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: TMText(
                      balance?.netValue.toStringAsFixed(2) ?? "0.00",
                      style: TMTextStyle.px42,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: TMText(
                          balance?.pnl.toStringAsFixed(2) ?? "0.00",
                          style: TMTextStyle.px22,
                          color: TMTheme.forestGreen,
                        ),
                      ),
                    ),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: TMText(
                          "${balance?.pnlPercentage.toStringAsFixed(2) ?? 0.00}%",
                          style: TMTextStyle.px22,
                          color: TMTheme.forestGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      );
}
