import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/presentation/common/theme/tm_theme.dart";

class FilterButton extends StatelessWidget {
  final VoidCallback onTap;

  const FilterButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: TMTheme.itemColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: TextField(
          style:
              const TextStyle(fontSize: 16, height: 1.2, color: TMTheme.black),
          onChanged: (value) {
            context.read<PortfolioCubit>().searchPositions(value);
          },
          decoration: const InputDecoration(
            hintText: "Search by ticker or company name...",
            hintStyle: TextStyle(fontSize: 16, color: TMTheme.grey),
            prefixIcon: Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.search, size: 20, color: TMTheme.black),
            ),
            prefixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),
            isDense: true,
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,
          ),
        ),
      );
}
