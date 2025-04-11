import 'package:flutter/material.dart';

class PortfolioText extends StatelessWidget {
  const PortfolioText({super.key});

  @override
  Widget build(BuildContext context) => const Text(
    "Portfolio",
    style: TextStyle(
      fontSize: 35,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  );
}
