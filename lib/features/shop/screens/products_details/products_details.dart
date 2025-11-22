import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/curved_edges_widgets.dart';
import 'package:mobile_app/common/widgets/icons/circular_icons.dart';
import 'package:mobile_app/common/widgets/images/rounded_rect_image.dart';
import 'package:mobile_app/common/widgets/products/product_cards/sale_tag_widget.dart';
import 'package:mobile_app/common/widgets/texts/product_price.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_image_slider.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/ratings_and_share_button_widget.dart';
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
                  ERatingAndShareWidget(ratings: "5.0", numberOfReviews: "189",),

                  /// Price, Title, Stock and Brand
                  Column(
                    // This Contains Product Metadata
                    children: [
                      /// Price and Discount
                      Row(
                        children: [
                          // Sale/Discount Tag
                          ESaleTagWidget(discountText: "25%"),

                        ],
                      )
                    ],
                  )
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
