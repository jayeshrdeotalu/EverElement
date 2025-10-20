import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:mobile_app/common/widgets/image_text/image_text.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_categories.dart';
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
            EPromoSlider(),
          ],
        ),
      ),
    );
  }
}

class EPromoSlider extends StatelessWidget {
  const EPromoSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    // Creating instance of the controller
    final controller = Get.put(EHomeController());

    return Padding(
      padding: const EdgeInsets.all(ESizes.defaultSpace),
      // Consist of Banner and bottom point navigation
      child: Column(
        children: [
          // Adding Slider to glide the images ( auto and manual)
          CarouselSlider(
            items: [
              ERoundedRectImage(imageUrl: EImages.bannerImage1),
              ERoundedRectImage(imageUrl: EImages.bannerImage2),
              ERoundedRectImage(imageUrl: EImages.bannerImage3),
              ERoundedRectImage(imageUrl: EImages.bannerImage4),
            ],
            options: CarouselOptions(
              autoPlay: true,
              viewportFraction: 1, // It is 0.8 by default
              onPageChanged: (index, _) => controller.updatePageIndicator(index),
            ),
          ),
    
          // Space between items
          const SizedBox(height: ESizes.spaceBtwItems),
    
          // Dot Navigation.
          // For this, we can have two ways to created a dot navigation.:
          // 1. Smooth page navigator : similar to the onboarding dot navigation
          // 2. Create custom dots widget.
          Obx(
              () => Row(
                mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for(int i = 0; i < 4; i ++)
                  ECircularContainer(
                    width: 20,
                    height: 4,
                    margin: EdgeInsets.only(right: 10),
                    // Assign the color according to the current index
                    backgroundColor: controller.carousalCurrentIndex.value == i? EColors.primary: Colors.grey,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EHomeController extends GetxController {

  // Create the instance of the controller
  static EHomeController get instance => Get.find();

  // Define the page index
  final Rx<int> carousalCurrentIndex = 0.obs;

  // Update the value of carousal index
  void updatePageIndicator(index){
    carousalCurrentIndex.value = index;
  }
}