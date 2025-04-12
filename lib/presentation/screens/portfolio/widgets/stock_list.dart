import "package:flutter/material.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/stock_item.dart";

class StockList extends StatelessWidget {
  const StockList({super.key});

  @override
  Widget build(BuildContext context) {
    final stocks = [
      {
        "symbol": "SXR8",
        "company": "iShares Core S&P 500",
        "price": "611.64",
        "amount": "5,134",
        "change": "8,4",
      },
      {
        "symbol": "GOOG",
        "company": "Alphabet Inc.",
        "price": "183.73",
        "amount": "2,220.4",
        "change": "12,1",
      },
      {
        "symbol": "TPR",
        "company": "Tapestry Inc.",
        "price": "61,56",
        "amount": "6777",
        "change": "11",
      },
      {
        "symbol": "QCOM",
        "company": "Qualcomm Inc.",
        "price": "157,20",
        "amount": "785,50",
        "change": "5",
      },
    ];

    return ListView.separated(
      itemCount: stocks.length,
      separatorBuilder: (_, __) => const Divider(height: 30),
      itemBuilder: (context, index) {
        final stock = stocks[index];

        return StockItem(
          symbol: stock["symbol"]!,
          company: stock["company"]!,
          price: stock["price"]!,
          change: stock["change"]!,
          amount: stock["amount"]!,
        );
      },
    );
  }
}
