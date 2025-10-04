import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/device/device_utility.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'onboarding_screen/widgets/onboarding_navigation_dots.dart';
import 'onboarding_screen/widgets/onboarding_next_button.dart';
import 'onboarding_screen/widgets/onboarding_page.dart';
import 'onboarding_screen/widgets/onboarding_skip.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Here pages are not static...but the navigation button, skip and circular button is static.
      // So we will be using pageviews for the pages to swipe
      // and stack widget to stack all the element.
      body: Stack(
        children: [
          /// Horizontal Scrollable pages
          PageView(
            children: const [
              OnBoardingPage(
                image: EImages.onBoardingImage1,
                title: ETexts.onBoardingTitle1,
                subtitle: ETexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: EImages.onBoardingImage2,
                title: ETexts.onBoardingTitle2,
                subtitle: ETexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: EImages.onBoardingImage3,
                title: ETexts.onBoardingTitle3,
                subtitle: ETexts.onBoardingSubTitle3,
              ),
            ],
          ),

          /// Skip button
          // Using positioned widget to position the widget
          const OnBoardingSkip(),

          /// Smooth Page Indicator
          const OnBoardingDotNavigation(),

          /// Next Button
          const OnBoardingNextButton(),
        ],
      ),
    );
  }
}





