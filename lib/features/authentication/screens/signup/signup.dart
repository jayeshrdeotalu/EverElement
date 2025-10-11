import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/login_signup/form_divider.dart';
import 'package:mobile_app/common/widgets/login_signup/social_buttons.dart';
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

            // crossAxisAlignment: CrossAxisAlignment.start, // To move the text to the left...but we will be using align widget
            /// Title
            children: [
              ESignUpHeader(),
              const SizedBox(height: ESizes.spaceBtwSections),

              /// Signup Form
              ESignUpForm(dark: dark),
              SizedBox(height: ESizes.spaceBtwSections,),

              /// Divider
              EFormDivider(dividerText: ETexts.orSignUpWith.capitalize!, dark: dark,),
              SizedBox(height: ESizes.spaceBtwSections,),

              /// Social Buttons
              ESocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}

class ESignUpHeader extends StatelessWidget {
  const ESignUpHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        ETexts.signupTitle,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}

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
              Expanded( // Wrapped it inside a expanded/flexiable widget due to overflowing text.
                child: Text.rich(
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
              ),
            ],
          ),
          SizedBox(height: ESizes.spaceBtwSections,),
    
          /// Signup Button
          // Sized box to make full width
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: (){},
                child: const Text(ETexts.createAccount)),
          ),
        ],
      ),
    );
  }
}
