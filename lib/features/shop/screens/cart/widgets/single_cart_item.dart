import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

import '../../../../../common/widgets/images/rounded_rect_image.dart';
import 'package:mobile_app/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:mobile_app/common/widgets/texts/product_title.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';

class ESingleCartItem extends StatelessWidget {
  const ESingleCartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final isDark = EHelperFunctions.isDarkMode(context);

    return Row(
      children: [
        /// Product Image
        ERoundedRectImage(
          imageUrl: EImages.productImage1,
          width: 60,
          height: 60,
          padding: EdgeInsets.all(ESizes.sm),
          backgroundColor: isDark ? EColors.darkerGrey : EColors.light,
        ),
        SizedBox(width: ESizes.spaceBtwItems,),

        /// Title. Price & Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Brand Title
              EBrandTitleTextWithVerifiedIcon(title: 'Fair & Lovely'),
              EProductTitleText(title: "Very Good Cream with Description", maxLine: 1),

              /// Attributes
              // Will be added dynamically
              Text.rich(
                  TextSpan(
                      children: [
                        TextSpan(text: "Color ", style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: "Green ", style: Theme.of(context).textTheme.bodyLarge),
                        TextSpan(text: "Size ", style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: "UK 8 ", style: Theme.of(context).textTheme.bodyLarge),
                      ]
                  )
              )
            ],
          ),
        )
      ],
    );
  }
}