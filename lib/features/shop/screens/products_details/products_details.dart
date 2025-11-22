import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/curved_edges_widgets.dart';
import 'package:mobile_app/common/widgets/icons/circular_icons.dart';
import 'package:mobile_app/common/widgets/images/rounded_rect_image.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_image_slider.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EProductDetails extends StatelessWidget {
  const EProductDetails({super.key});

  /// This screen will contain:
  ///  1. Body
  ///  2. Bottom Navigation

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product Image Slider
            EProductImageSlider(),

            /// Product Details
            Padding(
              padding: EdgeInsets.only(
                right: ESizes.defaultSpace,
                bottom: ESizes.defaultSpace,
                left: ESizes.defaultSpace,
              ),
              child: Column(
                children: [
                  /// Rating and share button
                  Row(
                    children: [
                      // Rating Icon
                      const Icon(Iconsax.star5, color: EColors.amber, size: 24),

                      // Space btw
                      SizedBox(width: ESizes.spaceBtwItems / 2),

                      // This will contain : Ratings and number of reviews
                      Row(
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "5.0 ",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                TextSpan(text: '(189)'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// Price, Title, Stock and Brand
                  /// Attributes
                  /// Checkout Button
                  /// Description
                  /// Reviews
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
