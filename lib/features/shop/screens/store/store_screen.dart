import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/app_bar/tab_bar.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:mobile_app/common/widgets/products/cart/cart_icon.dart';
import 'package:mobile_app/common/widgets/search_bar_container/search_bar_container.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
import 'package:mobile_app/features/shop/screens/store/widgets/brand_card_widget.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EStoreScreen extends StatelessWidget {
  const EStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    // Wrapped With Tab Controller as it is required for tab bar
    return DefaultTabController(
      length: 6, // Same as number of tabs in tab bar
      child: Scaffold(
        /// This screen is divided into two parts.
        /// 1. Search and Feature Brands window
        /// 2.  Categories and products.
        appBar: EAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            /// Cart icon button
            ECartCounterIcon(onPressed: () {}),
          ],
        ),

        /// Body: Nested Scroll View
        body: NestedScrollView(
          headerSliverBuilder: (_, isInnerBoxScrollable) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                // to remove the back button
                pinned: true,
                // Make it unmovable
                floating: true,
                // make it float
                backgroundColor: dark ? EColors.black : Colors.white,
                expandedHeight: 440,

                flexibleSpace: Padding(
                  padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
                  // cant use column as it has a bound able height so might get a error,
                  // hence using a listview with scrolling off.
                  child: ListView(
                    shrinkWrap: true,
                    // to make it use only the space required by the child widgets
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      ESearchBarContainer(
                        placeholder: "Search in Store",
                        showBackgroundColor: false,
                        padding: EdgeInsetsGeometry.zero,
                      ),
                      // Space between sections.
                      SizedBox(height: ESizes.spaceBtwSections / 2),

                      /// Featured brands
                      // Section Heading
                      ESectionHeading(
                        heading: 'Featured Brands',
                        onPressed: () {},
                      ),

                      SizedBox(height: ESizes.spaceBtwSections / 2),

                      // Custom Brand
                      EGridLayout(
                        itemCount: 4,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index) {
                          return EBrandCardWidget(dark: dark);
                        },
                      ),
                    ],
                  ),
                ),

                // Need to create a preferred widget so that UI wont hinder when collasped.
                bottom: const ETabBar(
                  tabs: [
                    Tab(child: Text("Sports")),
                    Tab(child: Text("Electronics")),
                    Tab(child: Text("Cloths")),
                    Tab(child: Text("Furniture")),
                    Tab(child: Text("Groceries")),
                    Tab(child: Text("Cosmetics")),
                  ],
                ),
              ),
            ];
          },

          // Body Contains the tab bar view for each tab
          body: TabBarView(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
                child: Column(
                  children: [
                    /// Contains Top k brands and their Products(mixed)

                    /// Brands
                    EBrandShowcaseWidget(dark: dark),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EBrandShowcaseWidget extends StatelessWidget {
  const EBrandShowcaseWidget({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return ERoundedContainer(
      showBorder: true,
      borderColor: EColors.darkerGrey,
      backGroundColor: EColors.transparent,
      padding: EdgeInsetsGeometry.all(ESizes.md),
      margin: EdgeInsetsGeometry.only(
        bottom: ESizes.spaceBtwItems,
      ),
      child: Column(
        children: [
          /// Brand with Products Count
          EBrandCardWidget(dark: dark),
    
          /// Brand Top 3 Products
          Row(
            children: [
              // Top 3 product images
              Expanded(
                child: ERoundedContainer(
                  height: 100,
                  backGroundColor: dark
                      ? EColors.darkerGrey
                      : EColors.light,
                  margin: const EdgeInsetsGeometry.only(
                    right: ESizes.sm,
                  ),
                  padding: EdgeInsetsGeometry.all(ESizes.md),
                  child: Image(
                    image: AssetImage(EImages.productImage2),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Expanded(
                child: ERoundedContainer(
                  height: 100,
                  backGroundColor: dark
                      ? EColors.darkerGrey
                      : EColors.light,
                  margin: const EdgeInsetsGeometry.only(
                    right: ESizes.sm,
                  ),
                  padding: EdgeInsetsGeometry.all(ESizes.md),
                  child: Image(
                    image: AssetImage(EImages.productImage2),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Expanded(
                child: ERoundedContainer(
                  height: 100,
                  backGroundColor: dark
                      ? EColors.darkerGrey
                      : EColors.light,
                  margin: const EdgeInsetsGeometry.only(
                    right: ESizes.sm,
                  ),
                  padding: EdgeInsetsGeometry.all(ESizes.md),
                  child: Image(
                    image: AssetImage(EImages.productImage2),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
