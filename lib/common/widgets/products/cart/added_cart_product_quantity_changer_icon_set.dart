import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

import '../../../../utlis/constants/colors.dart';
import '../../../../utlis/constants/sizes.dart';
import '../../icons/circular_icons.dart';

class EAddedProductQuantityChangerIconSet extends StatelessWidget {
  const EAddedProductQuantityChangerIconSet({
    super.key, this.width = 40, this.height = 40, this.size,
  });

  final double? width, height, size;

  @override
  Widget build(BuildContext context) {

    final bool isDark = EHelperFunctions.isDarkMode(context);

    return Row(
      children: [
        ECircularIcon(
          icon: Iconsax.minus,
          backgroundColor: isDark? EColors.light.withValues(alpha: 0.8): EColors.darkerGrey ,
          width: width,
          height: height,
          iconColor: isDark? EColors.black: EColors.white,
          size: size,
        ),

        const SizedBox(width: ESizes.spaceBtwItems),
        Text('2', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(width: ESizes.spaceBtwItems),

        ECircularIcon(
          icon: Iconsax.add,
          backgroundColor: EColors.primary,
          width: width,
          height: height,
          iconColor: EColors.white,
          size: size,
        ),
      ],
    );
  }
}