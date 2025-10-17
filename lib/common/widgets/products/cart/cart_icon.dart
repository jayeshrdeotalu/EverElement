import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utlis/constants/colors.dart';

class ECartCounterIcon extends StatelessWidget {
  const ECartCounterIcon({
    super.key, required this.onPressed, required this.iconColor,
  });

  final VoidCallback onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(onPressed: onPressed, icon: Icon(Iconsax.shopping_bag), color: iconColor,),
        // To add a count, we will be creating circular container with the count inside.
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: EColors.black.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(100)
            ),
            child: Text('2', textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge!.apply(color: EColors.white),) , // TODO: Make the numbering dynamic
          ),
        )
      ],
    );
  }
}