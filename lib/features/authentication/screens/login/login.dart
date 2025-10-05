import 'package:flutter/material.dart';
import 'package:mobile_app/common/styles/spacing_styles.dart';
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
      body: SingleChildScrollView( // We need scrolling for small screen
        child: Padding(
          padding: ESpacingStyle.paddingWithAppBarHeight,
          child: Column(
            /// The login page will contain :
            /// 1. Header: Logo and some message
            /// 2. Form: contains authentication/register form
            /// 3. Divider: line dividing the space
            /// 4. Footer: login from google/auto-logger
            children: [
              // The logo and the header message will be in one column
              LoginHeader(dark: dark),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginHeader extends StatelessWidget {
  const LoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      // set alignment either to left or center
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image(image: AssetImage(dark? EImages.lightAppLogo: EImages.lightAppLogo),
        height: 150,),
        Text(ETexts.loginTitle, style: Theme.of(context).textTheme.headlineMedium,),
        // Space between titles
        const SizedBox(height: ESizes.sm,),
        Text(ETexts.loginSubTitle, style: Theme.of(context).textTheme.bodyMedium,),
      ],
    );
  }
}
