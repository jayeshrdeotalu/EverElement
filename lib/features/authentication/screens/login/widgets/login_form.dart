import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/features/Navigation/bottom_navigation_menu.dart';
import 'package:mobile_app/features/authentication/screens/password_configuration/forget_password.dart';
import 'package:mobile_app/features/authentication/screens/signup/signup.dart';

import '../../../../../utlis/constants/image_strings.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../../../utlis/constants/text_strings.dart';
import 'package:get/get.dart';


class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: ESizes.spaceBtwSections),
      // As the form and the header are different section
      child: Form(
        child: Column(
          // Form only provides single child.
          children: [
            /// Email field
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: ETexts.email,
              ),
            ),

            // Adding space btw
            const SizedBox(height: ESizes.spaceBtwInputFields),

            /// Password field
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: ETexts.password,
                suffixIcon: Icon(
                  Iconsax.eye_slash,
                ), // because it is a toggle input box
              ),
            ),

            // Adding space but small space
            const SizedBox(height: ESizes.spaceBtwInputFields / 2),

            /// Remember Me and Forget Password
            // As they are in same line
            Row(
              // To add space between the fields, will be using mainAxisAlignment
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Remember Me: Text box and check box
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    // Will write function later
                    const Text(ETexts.rememberMe),
                  ],
                ),

                /// Forget Password
                TextButton(
                  onPressed: () => Get.to(() => const EForgetPasswordScreen()),
                  child: Text(ETexts.forgetPassword),
                ),
                // Will create a forget password screen later
              ],
            ),

            // Space btw fields
            const SizedBox(height: ESizes.spaceBtwInputFields),

            /// Sign in Button
            // The sizes of the button depends upon the app design, here i am making it as full width button.
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.offAll(() => const ENavigationMenu()),
                child: Text(ETexts.signIn),
              ),
            ),

            // Space btw inputs
            const SizedBox(height: ESizes.spaceBtwInputFields),
            // or try adding space between items

            /// Signup / Create Account button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>  Get.to(() => const ESignupScreen()),
                child: Text(ETexts.createAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}