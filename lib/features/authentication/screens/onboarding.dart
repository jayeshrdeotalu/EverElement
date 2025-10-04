import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';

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
          // Horizontal Scrollable pages
          PageView(
            children: [
              Padding(
                padding: const EdgeInsets.all(ESizes.defaultSpace),
                child: Column(
                  children: [
                    Image(
                      width: EHelperFunctions.screenWidth() * 0.8, // 80% of screen width will br used
                      height: EHelperFunctions.screenHeight() * 0.6, // 60% of screen height
                      image: const AssetImage(EImages.onBoardingImage1),
                    ),
                    Text(
                      ETexts.onBoardingTitle1,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: ESizes.spaceBtwItems),
                    Text(
                      ETexts.onBoardingSubTitle1,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
