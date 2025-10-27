import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/styles/shadows.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_rect_image.dart';
import 'package:mobile_app/common/widgets/icons/circular_icons.dart';
import 'package:mobile_app/common/widgets/texts/product_price.dart';
import 'package:mobile_app/common/widgets/texts/product_title.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EProductCardVertical extends StatelessWidget {
  const EProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    return InkWell(
      child: Container(
        // It is mainly divided into two parts
        // 1. Product Image with price discount tag and wishlist icon
        // 2. Heading and price with add to cart button.

        // Structure :
        /// Container -> Column -> (Stack -> (RoundedRectImage + discountAndWishlistRow) + (Title + price + AddToCartButton)
        width: 180,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [EShadowStyle.verticalProductShadow],
          borderRadius: BorderRadiusGeometry.circular(
            ESizes.productImageRadius,
          ),
          color: dark ? EColors.darkerGrey : Colors.white,
        ),

        child: Column(
          /// Thumbnail, wishlist button and discount tag
          children: [
            ERoundedContainer(
              height: 180,
              padding: EdgeInsets.all(ESizes.sm),
              backGroundColor: dark ? EColors.dark : EColors.light,
              child: Stack(
                children: [
                  // Thumbnail
                  SizedBox(
                    width: double.infinity,
                    child: const ERoundedRectImage(
                      imageUrl: EImages.productImage5,
                    ),
                  ),

                  // Sale Tag/ discount tag
                  Positioned(
                    top: 12,
                    child: ERoundedContainer(
                      backGroundColor: EColors.secondary.withValues(alpha: 0.8),
                      radius: ESizes.sm,
                      padding: const EdgeInsets.symmetric(
                        horizontal: ESizes.sm,
                        vertical: ESizes.xs,
                      ),
                      child: Text(
                        '25',
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge!.apply(color: EColors.black),
                      ),
                    ),
                  ),

                  Positioned(
                    right: 0,
                    child: ECircularIcon(
                      icon: Iconsax.heart5,
                      iconColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            // Space between
            const SizedBox(height: ESizes.spaceBtwItems / 2),

            /// Product Price. details and Add to Cart Button
            Padding(
              padding: const EdgeInsetsGeometry.only(left: ESizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product title
                  EProductTitle(title: "Fair & Lovely"),

                  // Space between
                  const SizedBox(height: ESizes.spaceBtwItems / 2),

                  Row(
                    children: [
                      // Brand Name
                      Text(
                        "Nike",
                        style: Theme.of(context).textTheme.labelMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      // Space between
                      const SizedBox(width: ESizes.xs),

                      // Brand Logo
                      const Icon(
                        Iconsax.verify5,
                        color: EColors.primary,
                        size: ESizes.iconXs,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// Spacer Widget: It will utilise the maximum space given to the widget.
            // The card can be of different lengths, it can cause uneven between. hence using spacer
            Spacer(),

            /// Price and Add to cart button.
            Padding(
              padding: const EdgeInsets.only(left: ESizes.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Price
                  EProductPriceText(price: '1250'),

                  // Add to cart button
                  Container(
                    width: ESizes.iconLg * 1.2,
                    height: ESizes.iconLg * 1.2,
                    decoration: BoxDecoration(
                      color: EColors.dark,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(ESizes.cardRadiusMd),
                        bottomRight: Radius.circular(ESizes.productImageRadius),
                      ),
                    ),
                    child: Icon(Iconsax.add, color: EColors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
