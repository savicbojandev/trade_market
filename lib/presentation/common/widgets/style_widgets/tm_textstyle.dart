import "package:flutter/material.dart";
import "package:trade_market/presentation/common/theme/lf_theme.dart";

enum TMTextStyle {
  px42(fontSize: 42),
  px36(fontSize: 36),
  px28(fontSize: 28),
  px26(fontSize: 26),
  px22(fontSize: 22),
  px20(fontSize: 20),
  px18(fontSize: 18),
  px16(fontSize: 16);

  const TMTextStyle({required this.fontSize});

  final double fontSize;

  TextStyle get textStyle => TextStyle(
    fontSize: fontSize,
    color: TMTheme.black,
    overflow: TextOverflow.clip,
  );
}
