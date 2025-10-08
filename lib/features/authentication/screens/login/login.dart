import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/styles/spacing_styles.dart';
import 'package:mobile_app/features/authentication/screens/login/widgets/login_divider.dart';
import 'package:mobile_app/features/authentication/screens/login/widgets/login_footer.dart';
import 'package:mobile_app/features/authentication/screens/login/widgets/login_form.dart';
import 'package:mobile_app/features/authentication/screens/login/widgets/login_header.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        // We need scrolling for small screen
        child: Padding(
          padding: ESpacingStyle.paddingWithAppBarHeight,
          child: Column(
            /// The login page will contain :
            /// 1. Header: Logo and some message
            /// 2. Form: contains authentication/register form
            /// 3. Divider: line dividing the space
            /// 4. Footer: login from google/auto-logger
            children: [
              /// The logo and the header message will be in one column
              LoginHeader(dark: dark),

              /// The main body will cover the form.
              LoginForm(),

              /// Adding Divider
              // Space was already added , as form was padded
              LoginDivider(dark: dark),

              // Space btw sections
              SizedBox(height: ESizes.spaceBtwSections,),

              /// Footer
              LoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}