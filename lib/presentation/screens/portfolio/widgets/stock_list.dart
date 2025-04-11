import 'package:flutter/material.dart';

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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRVI RED
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    stock["symbol"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      stock["price"]!,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      stock["amount"]!,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // DRUGI RED
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    stock["company"]!,
                    style: const TextStyle(fontSize: 16, color: Colors.black),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      stock["change"]!,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Mark value",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }
}
