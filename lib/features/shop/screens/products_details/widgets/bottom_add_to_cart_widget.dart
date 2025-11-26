import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/icons/circular_icons.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EBottomAddToCartWidget extends StatelessWidget {
  const EBottomAddToCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunctions.isDarkMode(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ESizes.defaultSpace,
        vertical: ESizes.defaultSpace / 2,
      ),

      decoration: BoxDecoration(
        color: isDark ? EColors.darkerGrey : EColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ESizes.cardRadiusLg),
          topRight: Radius.circular(ESizes.cardRadiusLg),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Plus-Minus Button
          Row(
            children: [
              ECircularIcon(
                icon: Iconsax.minus,
                backgroundColor: EColors.darkerGrey,
                width: 40,
                height: 40,
                iconColor: EColors.white,
              ),

              const SizedBox(width: ESizes.spaceBtwItems),
              Text('2', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(width: ESizes.spaceBtwItems),

              ECircularIcon(
                icon: Iconsax.add,
                backgroundColor: EColors.darkerGrey,
                width: 40,
                height: 40,
                iconColor: EColors.white,
              ),
            ],
          ),

          /// Add to Cart Button
          ElevatedButton(onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(ESizes.md),
                backgroundColor: EColors.black,
                side: const BorderSide(color: EColors.black),
              ),
              child: const Text("Add to Cart")),
        ],
      ),
    );
  }
}
