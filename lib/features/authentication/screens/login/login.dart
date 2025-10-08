import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/styles/spacing_styles.dart';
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

class LoginFooter extends StatelessWidget {
  const LoginFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: EColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Image(
              width: ESizes.iconMd,
              height: ESizes.iconMd,
              image: AssetImage(EImages.google),
            ),
          ),
        ),
    
        // Adding some space
        SizedBox(width: ESizes.spaceBtwItems,),
    
        // Second Logo
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: EColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Image(
              width: ESizes.iconMd,
              height: ESizes.iconMd,
              image: AssetImage(EImages.facebook),
            ),
          ),
        ),
      ],
    );
  }
}

class LoginDivider extends StatelessWidget {
  const LoginDivider({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            color: dark ? EColors.lightGrey : EColors.darkGrey,
            thickness: ESizes.dividerThickness,
            indent: 60,
            endIndent: 5,
          ),
        ),

        /// Adding Text
        Text(
          ETexts.orSignInWith.capitalize!,
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        Flexible(
          child: Divider(
            color: dark ? EColors.lightGrey : EColors.darkGrey,
            thickness: ESizes.dividerThickness,
            indent: 5,
            endIndent: 60,
          ),
        ),
      ],
    );
  }
}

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
                  onPressed: () {},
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
                onPressed: () {},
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
                onPressed: () {},
                child: Text(ETexts.createAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      // set alignment either to left or center
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image(
          image: AssetImage(dark ? EImages.darkAppLogo : EImages.lightAppLogo),
          height: 150,
        ),
        Text(
          ETexts.loginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        // Space between titles
        const SizedBox(height: ESizes.sm),
        Text(
          ETexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
