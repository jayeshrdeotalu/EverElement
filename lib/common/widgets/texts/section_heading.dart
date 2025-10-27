import 'package:flutter/material.dart';

class ESectionHeading extends StatelessWidget {
  const ESectionHeading({
    super.key,
    required this.heading,
    this.buttonText = "View all",
    this.onPressed,
    this.textColor,
    this.showActionButton = true,
  });

  final Color? textColor;
  final String heading, buttonText;
  final VoidCallback? onPressed;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Heading
        Text(
          heading,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.apply(color: textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // A button
        showActionButton
            ? TextButton(onPressed: () => onPressed, child: Text(buttonText))
            : Container(),
      ],
    );
  }
}
