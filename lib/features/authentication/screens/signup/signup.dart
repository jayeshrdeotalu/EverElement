import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(),

      // Temporary... will be replaced with custom appbar...it adds back arrow by default
      body: Padding(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: SingleChildScrollView(
          child: Column(
            /// Title
            children: [
              Text(
                ETexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              // Space btw
              SizedBox(height: ESizes.spaceBtwSections),

              /// Signup Form
              Form(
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
                    SizedBox(height: ESizes.spaceBtwInputFields),

                    /// Username Field
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: ETexts.username,
                        prefixIcon: Icon(Iconsax.user_edit),
                      ),
                    ),

                    // Space btw input fields
                    SizedBox(height: ESizes.spaceBtwInputFields),

                    /// Email
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: ETexts.email,
                        prefixIcon: Icon(Iconsax.direct),
                      ),
                    ),

                    // Space btw input fields
                    SizedBox(height: ESizes.spaceBtwInputFields),

                    /// Phone Number
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: ETexts.phoneNumber,
                        prefixIcon: Icon(Iconsax.call),
                      ),
                    ),

                    // Space btw input fields
                    SizedBox(height: ESizes.spaceBtwInputFields),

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
                    SizedBox(height: ESizes.spaceBtwInputFields),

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
                        SizedBox(width: ESizes.spaceBtwItems),

                        // Text
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${ETexts.iAgreeTo} ',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),

                              TextSpan(
                                text: '${ETexts.privacyPolicy} ',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .apply(
                                      color: dark
                                          ? EColors.white
                                          : EColors.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: dark
                                          ? EColors.white
                                          : EColors.primary,
                                    ),
                              ),

                              TextSpan(
                                text: '${ETexts.and} ',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),

                              TextSpan(
                                text: '${ETexts.termsAndConditions} ',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .apply(
                                      color: dark
                                          ? EColors.white
                                          : EColors.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: dark
                                          ? EColors.white
                                          : EColors.primary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    /// Signup Button
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
