import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utlis/constants/colors.dart';
import '../../../../utlis/constants/sizes.dart';
import '../../icons/circular_icons.dart';

class EAddedProductQuantityChangerIconSet extends StatelessWidget {
  const EAddedProductQuantityChangerIconSet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}