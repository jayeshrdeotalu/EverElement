import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import '../../../../../common/widgets/app_bar/app_bar.dart';
import '../../../../../common/widgets/custom_shapes/containers/curved_edges_widgets.dart';
import '../../../../../common/widgets/icons/circular_icons.dart';
import '../../../../../common/widgets/images/rounded_rect_image.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/image_strings.dart';
import '../../../../../utlis/constants/sizes.dart';

class EProductImageSlider extends StatelessWidget {
  const EProductImageSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final bool isDark = EHelperFunctions.isDarkMode(context);

    return ECurvedEdgeWidget(

      // To design the product image, will be using clipped widget, which
      // We have created for home screen

      widgetToClip: Container(
        color: isDark ? EColors.darkerGrey : EColors.light,
        child: Stack(
          children: [
            /// Hero Image
            // All the widgets will be on the top of the main image
            // Need image container of fixed size
            SizedBox(
              height: 400,
              child: Padding(
                padding: EdgeInsetsGeometry.all(
                  ESizes.productImageRadius * 2,
                ),
                child: Center(
                  child: Image(
                    image: AssetImage(EImages.productImage1),
                  ),
                ),
              ),
            ),

            /// Image Slider.
            Positioned(
              left: ESizes.defaultSpace,
              right: 0,
              bottom: 30,
              child: Padding(
                padding: EdgeInsets.only(right: ESizes.defaultSpace),
                child: SizedBox(
                  // Wrapped with the sized box to give specific height
                  height: 80,
                  child: ListView.separated(
                    // Using Separated as we need to add a separator between the images
                    separatorBuilder: (_, __) =>
                        SizedBox(width: ESizes.spaceBtwItems),
                    scrollDirection: Axis.horizontal,
                    physics: AlwaysScrollableScrollPhysics(),
                    itemCount: 5,
                    itemBuilder: (_, index) => ERoundedRectImage(
                      width: 80,
                      backgroundColor: isDark
                          ? EColors.dark
                          : EColors.white,
                      border: Border.all(color: EColors.primary),
                      padding: EdgeInsetsGeometry.all(ESizes.sm),
                      imageUrl: EImages.productImage1,
                    ),
                  ),
                ),
              ),
            ),

            /// App Bar
            EAppBar(
              showBackArrow: true,
              actions: [
                // Wishlist Widget
                ECircularIcon(
                  icon: Iconsax.heart5,
                  iconColor: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}