import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/features/authentication/screens/signup/widgets/terms_and_conditions.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

import '../verify_email/verify_email.dart';

class ESignUpForm extends StatelessWidget {
  const ESignUpForm({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                // since the textformfied can not strech in the row widget, we use expanded widget to strech.
                child: TextFormField(
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: ETexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),

              SizedBox(width: ESizes.spaceBtwInputFields),

              Expanded(
                // since the textformfied can not strech in the row widget, we use expanded widget to strech.
                child: TextFormField(
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: ETexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),

          // Space btw input fields
          const SizedBox(height: ESizes.spaceBtwInputFields),

          /// Username Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: ETexts.username,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),

          // Space btw input fields
          const SizedBox(height: ESizes.spaceBtwInputFields),

          /// Email
          TextFormField(
            decoration: const InputDecoration(
              labelText: ETexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),

          // Space btw input fields
          const SizedBox(height: ESizes.spaceBtwInputFields),

          /// Phone Number
          TextFormField(
            decoration: const InputDecoration(
              labelText: ETexts.phoneNumber,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),

          // Space btw input fields
          const SizedBox(height: ESizes.spaceBtwInputFields),

          /// Password
          TextFormField(
            obscureText: true,
            decoration: const InputDecoration(
              labelText: ETexts.password,
              prefixIcon: Icon(Iconsax.password_check),
              suffixIcon: Icon(Iconsax.eye_slash),
            ),
          ),

          // Space btw input fields
          const SizedBox(height: ESizes.spaceBtwInputFields),

          /// Terms and Condition Checkbox
          Row(
            children: [
              SizedBox(
                height: 24,
                width: 24,
                child: Checkbox(value: true, onChanged: (value) {}),
              ),
              // Wrapped with the sized box widget to remove any space between form and checkbox from left

              // Space
              const SizedBox(width: ESizes.spaceBtwItems),

              // Text
              ETermsAndCondition(dark: dark),
            ],
          ),
          SizedBox(height: ESizes.spaceBtwSections,),

          /// Signup Button
          // Sized box to make full width
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: () => Get.to(() => const EVerifyEmailScreen()),
                child: const Text(ETexts.createAccount)),
          ),
        ],
      ),
    );
  }
}