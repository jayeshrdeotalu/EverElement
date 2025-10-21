import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../controllers/home/home_screen_controller.dart';
import 'package:get/get.dart';

class EPromoSliderDotNavigationUsingSmoothIndicator extends StatelessWidget {
  const EPromoSliderDotNavigationUsingSmoothIndicator({
    super.key,
    required this.controller,
    required this.banners,
  });

  final EHomeController controller;
  final List<String> banners;

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => AnimatedSmoothIndicator(
        activeIndex: controller.carousalCurrentIndex.value,
        count: banners.length,
        effect: ExpandingDotsEffect(
          activeDotColor: EColors.primary,
          dotColor: EColors.grey,
          dotHeight: 4,
          dotWidth: 16,
          spacing: 10,
        ),
      ),
    );
  }
}

class EPromoSliderDotNavigationUsingRowWidget extends StatelessWidget {
  const EPromoSliderDotNavigationUsingRowWidget({
    super.key,
    required this.banners,
    required this.controller,
  });

  final List<String> banners;
  final EHomeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (int i = 0; i < banners.length; i++)
            ECircularContainer(
              width: 20,
              height: 4,
              margin: EdgeInsets.only(right: 10),
              // Assign the color according to the current index
              backgroundColor: controller.carousalCurrentIndex.value == i
                  ? EColors.primary
                  : Colors.grey,
            ),
        ],
      ),
    );
  }
}