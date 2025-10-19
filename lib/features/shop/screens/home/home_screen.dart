import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';;
import '../../../../common/widgets/main_screen/primary_header_container.dart';
import '../../../../common/widgets/search_bar_container/search_bar_container.dart';

class EHomeScreen extends StatelessWidget {
  const EHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// Header widget
            // In the home screen, the first we create is a background shapes,
            // This are the custom shapes which make the ui more intitive
            EPrimaryHeaderContainer(
              child: Column(
                children: [
                  /// App Bar Widget
                  const EHomeAppBar(),

                  // Space between sections
                  SizedBox(height: ESizes.spaceBtwSections,),

                  /// Search Bar Widget
                  ESearchBarContainer(placeholder: "Search in Store", icon: Iconsax.search_normal)

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}