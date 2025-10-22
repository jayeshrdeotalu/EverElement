import 'package:flutter/material.dart';

class EProductTitle extends StatelessWidget {
  const EProductTitle({
    super.key,
    required this.title,
    this.isTitleBold = false,
  });

  final String title;
  final bool isTitleBold;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: TextAlign.left,
      style: isTitleBold
          ? Theme.of(context).textTheme.titleSmall
          : Theme.of(context).textTheme.labelLarge,
    );
  }
}
