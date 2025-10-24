import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:mobile_app/common/widgets/image_text/image_text.dart';
import 'package:mobile_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_categories.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_promo_slider.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import '../../../../common/widgets/custom_shapes/containers/rounded_rect_image.dart';
import '../../../../common/widgets/main_screen/primary_header_container.dart';
import '../../../../common/widgets/search_bar_container/search_bar_container.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utlis/constants/image_strings.dart';
import 'package:get/get.dart';

class EHomeScreen extends StatelessWidget {
  const EHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header widget
            // In the home screen, the first we create is a background shapes,
            // This are the custom shapes which make the ui more intitive
            EPrimaryHeaderContainer(
              child: Column(
                children: [
                  /// App Bar Widget
                  const EHomeAppBar(),

                  // Space between sections
                  SizedBox(height: ESizes.spaceBtwSections),

                  /// Search Bar Widget
                  ESearchBarContainer(
                    placeholder: "Search in Store",
                    icon: Iconsax.search_normal,
                  ),

                  // Space between sections
                  SizedBox(height: ESizes.spaceBtwSections),

                  /// Categories (horizontal list view)
                  EHomeCategories(),
                ],
              ),
            ),

            /// Banner Slider.
            const EPromoSlider(
              banners: [
                EImages.bannerImage1,
                EImages.bannerImage2,
                EImages.bannerImage3,
                EImages.bannerImage4,
              ],
            ),

            /// Sample Vertical Card
            // EProductCardVertical(),

            // Space between sections
            const SizedBox(height: ESizes.spaceBtwSections),

            /// Grid Layout
            GridView.builder(
              itemCount: 4,
              padding: EdgeInsets.zero,
              shrinkWrap: true,  // To take on the space needed
              physics: const NeverScrollableScrollPhysics(), // we already have the page scrollabe, no need of another scrollable
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // No of items to display
                mainAxisSpacing: ESizes.gridViewSpacing,
                crossAxisSpacing: ESizes.gridViewSpacing,
                mainAxisExtent: 288,
              ),
              itemBuilder: (_, index) => EProductCardVertical(),
            ),
          ],
        ),
      ),
    );
  }
}
