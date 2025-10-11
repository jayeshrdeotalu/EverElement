import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:get/get.dart';

import '../../login/login.dart';

class EVerifyEmailScreen extends StatelessWidget {
  const EVerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          // Adding back button and cross button
          // IconButton(onPressed: () => Get.back(), icon: const Icon(CupertinoIcons.clear)), // => This will make it go to the back screen 
          // which might be other email screen or signup screen. Hence it is doing same work as back button in appbar.
          // When we click on cross button we want to go back on the signup page, storing the user data first.
          IconButton(onPressed: () => Get.offAll(() => ELoginScreen()), icon: Icon(CupertinoIcons.clear)),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ESizes.defaultSpace),

          child: Column(
            children: [
              /// Image Animation
              /// Title & Subtitle
              /// Create Button
              /// Resend Button
            ],
          ),
        ),
      ),
    );
  }
}
