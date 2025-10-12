import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

class ENavigationMenu extends StatelessWidget {
  const ENavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(ENavigationController());

    return Scaffold(
      bottomNavigationBar: NavigationBar(
          height: ESizes.navigationBarHeight,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value, // It is the index which will change the screens from the navigation bar
          onDestinationSelected: (index) => controller.selectedIndex.value = index,
          // Destinations contains the screen on which we are going to use the navigation bar
          destinations: [
            // this will have the screens where we can jump.
            NavigationDestination(icon: Icon(Iconsax.menu), label: ETexts.home),
            NavigationDestination(icon: Icon(Iconsax.shop), label: ETexts.store),
            NavigationDestination(icon: Icon(Iconsax.heart), label: ETexts.wishlist),
            NavigationDestination(icon: Icon(Iconsax.user), label: ETexts.profile),
          ]),

      // In body, we need to pass the screen on which will appear when the icon on the navigation is clicked.
      // body: ,
    );
  }
}


class ENavigationController extends GetxController{ // Similar to what we created for the onboarding screens
    final Rx<int> selectedIndex = 0.obs;

    // List of containers corresponding to the navigation bar
   final screens = [Container(color: Colors.green,),
     Container(color: Colors.blue,),
     Container(color: Colors.orange,),
     Container(color: Colors.purple,),
   ];



}