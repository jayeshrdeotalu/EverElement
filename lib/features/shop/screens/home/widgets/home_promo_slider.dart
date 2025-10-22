import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/promo_slider_dot_navigation.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../../common/widgets/custom_shapes/containers/rounded_rect_image.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/image_strings.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../controllers/home/home_screen_controller.dart';

class EPromoSlider extends StatelessWidget {
  const EPromoSlider({super.key, required this.banners});

  final List<String> banners;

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
            items: banners
                .map((url) => ERoundedRectImage(imageUrl: url))
                .toList(),

            options: CarouselOptions(
              autoPlay: true,
              viewportFraction: 1, // It is 0.8 by default
              onPageChanged: (index, _) =>
                  controller.updatePageIndicator(index),
            ),
          ),

          // Space between items
          const SizedBox(height: ESizes.spaceBtwItems),

          // Dot Navigation.
          // For this, we can have two ways to created a dot navigation.:
          // 1. Smooth page navigator : similar to the onboarding dot navigation
          // 2. Create custom dots widget.
          /// Using Custom Widget.
          // EPromoSliderDotNavigationUsingRowWidget(banners: banners, controller: controller),

          /// Using Smooth Page Navigator
          // This gives more animated feel to the application
          EPromoSliderDotNavigationUsingSmoothIndicator(controller: controller, banners: banners),
        ],
      ),
    );
  }
}


