import "package:flutter/material.dart";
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
    child: const Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TMText("Balance", style: TMTextStyle.px26, fontWeight: FontWeight.w600),
        SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: TMText(
              "4124120",
              style: TMTextStyle.px42, // intentionally large
              fontWeight: FontWeight.w600,
              maxLines: 1,
            ),
          ),
        ),

        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: TMText(
                  "12.42",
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
                  "1131,52%",
                  style: TMTextStyle.px22,
                  color: TMTheme.forestGreen,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
