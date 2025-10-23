import 'package:flutter/material.dart';

class EProductTitle extends StatelessWidget {
  const EProductTitle({
    super.key,
    required this.title,
    this.isTitleBold = false, this.maxLine, this.textAlign = TextAlign.left,
  });

  final String title;
  final bool isTitleBold;
  final int? maxLine;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: textAlign,
      style: isTitleBold
          ? Theme.of(context).textTheme.titleSmall
          : Theme.of(context).textTheme.labelLarge,
      maxLines: maxLine,
      overflow: TextOverflow.ellipsis,
    );
  }
}
