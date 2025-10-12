import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:get/get.dart';

class EForgetPasswordScreen extends StatelessWidget {
  const EForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Heading
            Text(ETexts.forgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium,),
            const SizedBox(height: ESizes.spaceBtwItems,),
            Text(ETexts.forgetPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium,),
            const SizedBox(height: ESizes.spaceBtwSections,),

            /// Text Field
            TextFormField(
              decoration: const InputDecoration(
                prefix: Icon(Iconsax.direct_right),
                labelText: ETexts.email,
              ),
            ),
            const SizedBox(height: ESizes.spaceBtwSections,),

            /// Submit Button
            SizedBox(
              width: double.infinity,
                // Since we dont want to store the instance of this class in call stack, 
                // i.e. we dont want to come to this screen when back button is pressent in reset password screen
              // we will be using 'off function of Get'
                child: ElevatedButton(onPressed: () => Get.off(() => EResetPasswordScreen()), child: const Text(ETexts.submit)),
            ),
          ],
        ),),
      ),
    );
  }
}
