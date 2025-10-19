import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/device/device_utility.dart';
import '../../../../common/widgets/main_screen/primary_header_container.dart';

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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal:  ESizes.defaultSpace),
                    child: Container(
                      width: EDeviceUtils.getScreenWidth(context),
                      padding: EdgeInsetsGeometry.all(ESizes.md),
                      decoration: BoxDecoration(
                        color: EColors.white,
                        borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
                        border: Border.all(color: EColors.grey),
                      ),
                      child: Row(
                        children: [
                          const Icon(Iconsax.search_favorite, color: EColors.darkerGrey,),
                          const SizedBox(width: ESizes.spaceBtwItems,),
                          Text("Search in Store", style: Theme.of(context).textTheme.bodyMedium!.apply(color: EColors.darkerGrey),)
                        ],
                      ),
                    ),
                  )

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}