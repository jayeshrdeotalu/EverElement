import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:get/get.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import '../../../../utlis/helpers/helper_functions.dart';

class EResetPasswordScreen extends StatelessWidget {
  const EResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.offAll(() => ELoginScreen()), icon: Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Column(
          children: [
            /// Image (60 percent)
            Image(
              image: AssetImage(EImages.emailVerificationImage1),
              width: EHelperFunctions.screenWidth() * 0.8,
            ),

            // Space
            const SizedBox(height: ESizes.spaceBtwSections),

            /// Heading & Sub-heading
            Text(
              ETexts.changeYourPasswordTitle,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ESizes.spaceBtwItems),

            Text(
              ETexts.changeYourPasswordSubTitle,
              style: Theme.of(context).textTheme.labelMedium,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: ESizes.spaceBtwSections),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.offAll(() => ELoginScreen()),
                child: Text(ETexts.done),
              ),
            ),

            const SizedBox(height: ESizes.spaceBtwItems),

            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: (){},
                child: Text(ETexts.resendEmail),
              ),
            ),
          ],
        ),),
      ),
    );
  }
}
