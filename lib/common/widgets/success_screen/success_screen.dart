import 'package:flutter/material.dart';
import 'package:mobile_app/common/styles/spacing_styles.dart';

import '../../../utlis/constants/image_strings.dart';
import '../../../utlis/constants/sizes.dart';
import '../../../utlis/constants/text_strings.dart';
import '../../../utlis/helpers/helper_functions.dart';

/// Success Screen a Screen which which will be used in various places throughout the application.
/// It is better to create a common success screen.

class ESuccessScreen extends StatelessWidget {
  const ESuccessScreen({super.key, required this.image, required this.title, required this.subTitle, this.onPressed, required this.buttonText});

  // Strings variable
  final String image, title, subTitle, buttonText;

  // action function variable
  final VoidCallback? onPressed; // ? => making it optional

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: ESpacingStyle.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              /// Image
              Image(
                image: AssetImage(image),
                width: EHelperFunctions.screenWidth() * 0.8,
              ),

              // Space
              const SizedBox(height: ESizes.spaceBtwSections),

              /// Heading & Sub-heading
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),

              Text(
                subTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),

              /// Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: Text(buttonText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
