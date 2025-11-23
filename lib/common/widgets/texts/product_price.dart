import 'package:flutter/material.dart';

class EProductPriceText extends StatelessWidget {
  const EProductPriceText({
    super.key,
    this.currencySign = '₹',
    required this.price,
    this.maxLines = 1,
    this.isTitleBold = false,
    this.lineThrough = false,
    this.isCustomStyle = false,
    this.customStyle,
  });

  final String currencySign, price;
  final int maxLines;
  final bool isTitleBold, isCustomStyle;
  final bool lineThrough;
  final TextStyle? customStyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      currencySign + price,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: isCustomStyle
          ? customStyle
          : isTitleBold
          ? Theme.of(context).textTheme.headlineMedium!.apply(
              decoration: lineThrough ? TextDecoration.lineThrough : null,
            )
          : Theme.of(context).textTheme.titleLarge!.apply(
              decoration: lineThrough ? TextDecoration.lineThrough : null,
            ),
    );
  }
}
