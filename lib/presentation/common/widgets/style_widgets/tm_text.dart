import "package:flutter/material.dart";
import "package:trade_market/presentation/common/widgets/style_widgets/tm_textstyle.dart";

class TMText extends StatelessWidget {
  final String data;
  final TMTextStyle style;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const TMText(
    this.data, {
    required this.style,
    this.color,
    this.fontWeight,
    this.textAlign = TextAlign.center,
    this.maxLines,
    this.overflow,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Text(
    data,
    textAlign: textAlign,
    maxLines: maxLines,
    style: style.textStyle.copyWith(
      color: color,
      fontWeight: fontWeight,
      overflow: overflow,
    ),
  );
}
