import 'package:flutter/material.dart';
import 'package:mobile_app/common/styles/spacing_styles.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';

import '../../../utlis/constants/image_strings.dart';
import '../../../utlis/constants/sizes.dart';
import '../../../utlis/constants/text_strings.dart';
import '../../../utlis/helpers/helper_functions.dart';
import 'package:get/get.dart';

/// Success Screen a Screen which which will be used in various places throughout the application.
/// It is better to create a common success screen.

class ESuccessScreen extends StatelessWidget {
  const ESuccessScreen({super.key});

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
                image: const AssetImage(EImages.emailVerificationImage1),
                width: EHelperFunctions.screenWidth() * 0.8,
              ),

              // Space
              const SizedBox(height: ESizes.spaceBtwSections),

              /// Heading & Sub-heading
              Text(
                ETexts.yourAccountCreatedTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),

              Text(
                ETexts.yourAccountCreatedSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),

              /// Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.offAll(() => ELoginScreen()),
                  child: Text(ETexts.continue_),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
