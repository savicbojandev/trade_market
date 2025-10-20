import "package:flutter/material.dart";
import "package:trade_market/core/extensions/context_loc.dart";
import "package:trade_market/presentation/common/theme/tm_theme.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_text.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_textstyle.dart";

class StockItem extends StatelessWidget {
  const StockItem({
    super.key,
    required this.symbol,
    required this.company,
    required this.price,
    required this.change,
    required this.amount,
    required this.quantity,
    required this.pnl,
    required this.pnlPercentage,
  });

  final String symbol;
  final String company;
  final String price;
  final String change;
  final String amount;
  final double quantity;
  final double pnl;
  final double pnlPercentage;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TMText(
                  context.loc.you_have_qty(quantity.toStringAsFixed(2)),
                  style: TMTextStyle.px16,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: TMText(
                      "${pnl.toStringAsFixed(2)}  ${pnlPercentage.toStringAsFixed(2)}%",
                      style: TMTextStyle.px16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TMText(
                      symbol,
                      style: TMTextStyle.px22,
                      fontWeight: FontWeight.bold,
                      overflow: TextOverflow.ellipsis,
                    ),
                    TMText(
                      company,
                      style: TMTextStyle.px16,
                      color: TMTheme.black,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            TMText(price, style: TMTextStyle.px22),
                            TMText(
                              change,
                              style: TMTextStyle.px16,
                              color: TMTheme.grey,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TMText(amount, style: TMTextStyle.px22),
                    TMText(
                      context.loc.market_value,
                      style: TMTextStyle.px16,
                      color: TMTheme.grey,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
}
