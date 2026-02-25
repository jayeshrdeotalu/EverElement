import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/features/shop/screens/cart/cart_screen.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import 'package:get/get.dart';
import '../../../../utlis/constants/colors.dart';

class ECartCounterIcon extends StatelessWidget {
  const ECartCounterIcon({
    super.key,
    required this.onPressed,
    this.customStyle = false,
    this.iconColor,
    this.countColor,
    this.countBackGroundColor,
  });

  final VoidCallback onPressed;
  final bool customStyle;
  final Color? iconColor, countColor, countBackGroundColor;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    return Stack(
      children: [
        IconButton(
          onPressed: () => Get.to(() => ECartScreen()),
          icon: Icon(Iconsax.shopping_bag),
          color: customStyle
              ? iconColor
              : dark
              ? EColors.white
              : EColors.black,
        ),
        // To add a count, we will be creating circular container with the count inside.
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: customStyle
                  ? countBackGroundColor
                  : dark
                  ? EColors.white
                  : EColors.black,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              '0',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelLarge!.apply(
                color: customStyle
                    ? countColor
                    : dark
                    ? EColors.black
                    : EColors.white,
              ),
            ), // TODO: Make the numbering dynamic
          ),
        ),
      ],
    );
  }
}
