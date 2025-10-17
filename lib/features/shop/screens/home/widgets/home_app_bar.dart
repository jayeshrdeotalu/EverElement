import 'package:flutter/material.dart';
import '../../../../../common/widgets/app_bar/app_bar.dart';
import '../../../../../common/widgets/products/cart/cart_icon.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/text_strings.dart';

class EHomeAppBar extends StatelessWidget {
  const EHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return EAppBar(
      // Title will contain a coloum, containing the welcome messages.
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(ETexts.homeAppBarTitle, style: Theme
              .of(context)
              .textTheme
              .labelMedium!
              .apply(color: EColors.grey),),
          Text(ETexts.homeAppBarSubTitle, style: Theme
              .of(context)
              .textTheme
              .titleSmall!
              .apply(color: EColors.white),),
        ],
      ),

      /// Action buttons in thr appbar
      actions: [
        /// Card Menu
        // To make a cart menu, we will be needing a stack property to stack icons.
        ECartCounterIcon(
          onPressed: () {},
          iconColor: EColors.white,
        )
      ],
    );
  }
}
