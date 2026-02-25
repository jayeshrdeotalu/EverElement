import 'package:flutter/material.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';
import 'package:mobile_app/features/personalization/screens/profile/profile_screen.dart';
import 'package:mobile_app/features/shop/screens/home/home_screen.dart';
import 'package:mobile_app/features/shop/screens/store/store_screen.dart';
import 'package:mobile_app/features/shop/screens/wishlist/wishlist_screen.dart';
import 'package:mobile_app/utlis/theme/theme.dart';
import 'package:mobile_app/features/authentication/screens/onboarding_screen/onboarding.dart';
import 'package:get/get.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      // Keeps the theme same as system's theme.
      theme: EAppTheme.lightTheme,
      // When the theme mode is light, the styles and theme in this theme data will be reflected
      darkTheme: EAppTheme.darkTheme, // Same as above for the dark theme.

      // home: const OnBoardingScreen(),
      home: const EHomeScreen(),
      // home: const ELoginScreen(),
      // home: const EProfileScreen(),


    );
  }
}