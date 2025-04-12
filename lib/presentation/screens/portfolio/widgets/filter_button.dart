import "package:flutter/material.dart";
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
    child: const TextField(
      style: TextStyle(fontSize: 16, height: 1.2, color: TMTheme.black),
      decoration: InputDecoration(
        hintText: "Search by name...",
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

    // const Row(
    //   mainAxisAlignment: MainAxisAlignment.start,
    //   children: [
    //
    //     SizedBox(width: 10),
    //     Text("Filter by name or currency", style: TextStyle(fontSize: 20)),
    //   ],
    // ),
  );
}
