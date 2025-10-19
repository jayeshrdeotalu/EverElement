import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import '../../../../common/widgets/main_screen/primary_header_container.dart';
import '../../../../common/widgets/search_bar_container/search_bar_container.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utlis/constants/image_strings.dart';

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
                  SizedBox(height: ESizes.spaceBtwSections),

                  /// Search Bar Widget
                  ESearchBarContainer(
                    placeholder: "Search in Store",
                    icon: Iconsax.search_normal,
                  ),

                  // Space between sections
                  SizedBox(height: ESizes.spaceBtwSections),

                  /// Categories (horizontal list view)
                  // Need padding on the left side but not at the right side.
                  // This section contains a heading , with view all button(optional) on the right side

                  // Heading
                  Padding(
                    padding: const EdgeInsets.only(left: ESizes.defaultSpace),
                    child: Column(
                      children: [
                        ESectionHeading(
                          heading: 'Popular Categories',
                          showActionButton: false,
                          textColor: EColors.white,
                        ),

                        // Space between items
                        SizedBox(height: ESizes.spaceBtwItems),

                        // Horizontal list view for categories
                        // we can use listview widget, but since we will need to fetch the data from the backend,
                        // we will be using a builder , which can easily fetch the data from backend.
                        // for now it will take from the local storage.
                        SizedBox(
                          height: 80,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: 6, // TODO: make the count dynamic.
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (_, index,) // _ : context of the item builder, since we don't need it for.
                                {
                                  // This contains a Logo/Icon and the text at the bottom.
                                  return Padding(
                                    padding: const EdgeInsets.only(right: ESizes.spaceBtwItems),
                                    child: Column(
                                      children: [
                                        // Circular Icon
                                        const ECircularContainer(
                                          height: 56,
                                          width: 56,
                                          padding: ESizes.sm,
                                          radius: 56,
                                          backgroundColor: EColors.white,
                                          child: Center(
                                            // Contains the image
                                            child: Image(image: AssetImage(EImages.sportIcon), fit: BoxFit.cover, color: EColors.dark),
                                          ),
                                        ),

                                        // Space btw items
                                        SizedBox(height: ESizes.spaceBtwItems/2),

                                        // text below the icon
                                        // Need to wrap the text widget to sized box widget so that the text remain in fixed width
                                        SizedBox(
                                            width: 55,
                                            child: Text('Shoes', style: Theme.of(context).textTheme.labelMedium!.apply(color: EColors.white), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center,))
                                      ],
                                    ),
                                  );
                                },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
