import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import 'controllers/bottom_navigation_menu_controller.dart';

class ENavigationMenu extends StatelessWidget {
  const ENavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(ENavigationController());
    final dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      // To handle the obs index properly, we need to wrap the widget in obx widget.
      // It will automatically rebuilds the widget when change in the index value.
      bottomNavigationBar: Obx(
          () =>  NavigationBar(  // Making it as a function.
            height: ESizes.navigationBarHeight,
            elevation: 0,
            selectedIndex: controller.selectedIndex.value, // It is the index which will change the screens from the navigation bar
              // This will only change the icon index, we need to change the bodu along with it.
            onDestinationSelected: (index) => controller.selectedIndex.value = index,
            // Destinations contains the screen on which we are going to use the navigation bar
              // Bar colors to change based on the theme
              backgroundColor: dark? EColors.black: EColors.white,
            indicatorColor: dark? EColors.white.withValues(alpha: 0.1): EColors.black.withValues(alpha: 0.1),
            destinations: [
              // this will have the screens where we can jump.
              NavigationDestination(icon: Icon(Iconsax.menu), label: ETexts.home),
              NavigationDestination(icon: Icon(Iconsax.shop), label: ETexts.store),
              NavigationDestination(icon: Icon(Iconsax.heart), label: ETexts.wishlist),
              NavigationDestination(icon: Icon(Iconsax.user), label: ETexts.profile),
            ]),
      ),
      // In body, we need to pass the screen on which will appear when the icon on the navigation is clicked.
      body: Obx(() => controller.screens[controller.selectedIndex.value]), // This will change the screens to the index.
    );
  }
}