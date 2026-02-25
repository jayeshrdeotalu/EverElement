import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/images/rounded_rect_image.dart';
import 'package:mobile_app/common/widgets/products/cart/added_cart_product_quantity_changer_icon_set.dart';
import 'package:mobile_app/common/widgets/texts/brand_title_text.dart';
import 'package:mobile_app/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:mobile_app/common/widgets/texts/product_price.dart';
import 'package:mobile_app/common/widgets/texts/product_title.dart';
import 'package:mobile_app/features/shop/screens/cart/widgets/single_cart_item.dart';
import 'package:mobile_app/features/shop/screens/products_details/products_details.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class ESingleCartCardWidget extends StatelessWidget {
  const ESingleCartCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = EHelperFunctions.isDarkMode(context);

    return Column(
      children: [
        ESingleCartItem(),

        SizedBox(height: ESizes.spaceBtwItems),

        Row(
          children: [

            /// Adding extra space
            SizedBox(width: 76,),
            /// Add and Remove Button
            EAddedProductQuantityChangerIconSet(
              width: 32,
              height: 32,
              size: ESizes.md,
            ),

            /// Making it extreme right
            Spacer(),

            /// Product Prices
            Padding(
                padding: EdgeInsetsGeometry.only(right: ESizes.sm),
                child: EProductPriceText(price: '426')),
          ],
        ),
      ],
    );
  }
}
