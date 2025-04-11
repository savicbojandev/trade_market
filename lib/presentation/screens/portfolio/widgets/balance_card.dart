import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Balance",
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12),
          Text(
            "€ 32,432.54",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 48, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "€ 10.332.55",
                  style: TextStyle(fontSize: 22, color: Color(0xFF1C7430)),
                ),
                TextSpan(
                  text: " | ",
                  style: TextStyle(fontSize: 22, color: Colors.black),
                ),
                TextSpan(
                  text: "31,52%",
                  style: TextStyle(fontSize: 22, color: Color(0xFF1C7430)),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
