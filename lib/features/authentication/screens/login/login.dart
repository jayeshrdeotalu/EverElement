import 'package:flutter/material.dart';
import 'package:mobile_app/common/styles/spacing_styles.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView( // We need scrolling for small screen
        child: Padding(
          padding: ESpacingStyle.paddingWithAppBarHeight,
          child: Column(

          ),
        ),
      ),
    );
  }
}
