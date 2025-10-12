import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/success_screen/success_screen.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:get/get.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

import '../../login/login.dart';

class EVerifyEmailScreen extends StatelessWidget {
  const EVerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // To remove the default back arrow.
        actions: [
          // Adding back button and cross button
          // IconButton(onPressed: () => Get.back(), icon: const Icon(CupertinoIcons.clear)), // => This will make it go to the back screen
          // which might be other email screen or signup screen. Hence it is doing same work as back button in appbar.
          // When we click on cross button we want to go back on the signup page, storing the user data first.
          IconButton(
            onPressed: () => Get.offAll(() => const ELoginScreen()),
            icon: Icon(CupertinoIcons.clear),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ESizes.defaultSpace),

          child: Column(
            children: [
              /// Image Animation
              Image(
                image: const AssetImage(EImages.emailVerificationImage1),
                width: EHelperFunctions.screenWidth() * 0.8,
              ),

              // Space
              const SizedBox(height: ESizes.spaceBtwSections),

              /// Title, User Email & Subtitle
              Text(
                ETexts.confirmEmailTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),
              Text(
                'example_email@gmail.com',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),
              Text(
                ETexts.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ESizes.spaceBtwItems),

              /// Create Button
              // Full width button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(
                    () => ESuccessScreen(
                      image: EImages.emailVerificationImage1,
                      title: ETexts.yourAccountCreatedTitle,
                      subTitle: ETexts.yourAccountCreatedSubTitle,
                      onPressed: () => Get.offAll(() => const ELoginScreen()),
                      buttonText: ETexts.continue_,
                    ),
                  ),
                  child: Text(ETexts.continue_),
                ),
              ),
              const SizedBox(height: ESizes.spaceBtwItems),

              /// Resend Button
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: Text(ETexts.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
