import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/login_signup/form_divider.dart';
import 'package:mobile_app/common/widgets/login_signup/social_buttons.dart';
import 'package:mobile_app/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:mobile_app/features/authentication/screens/signup/widgets/signup_header.dart';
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

