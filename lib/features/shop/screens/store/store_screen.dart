import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:mobile_app/common/widgets/images/circular_image.dart';
import 'package:mobile_app/common/widgets/images/rounded_rect_image.dart';
import 'package:mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:mobile_app/common/widgets/products/cart/cart_icon.dart';
import 'package:mobile_app/common/widgets/search_bar_container/search_bar_container.dart';
import 'package:mobile_app/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/enums.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EStoreScreen extends StatelessWidget {
  const EStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      /// This screen is divided into two parts.
      /// 1. Search and Feature Brands window
      /// 2.  Categories and products.
      appBar: EAppBar(
        title: Text('Store', style: Theme.of(context).textTheme.headlineMedium),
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
            ),
          ];
        },
        body: Container(),
      ),
    );
  }
}

class EBrandCardWidget extends StatelessWidget {
  const EBrandCardWidget({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: ERoundedContainer(
        padding: EdgeInsetsGeometry.all(ESizes.sm),
        showBorder: true,
        backGroundColor: EColors.transparent,
        child: Row(
          children: [
            /// Brand Icon in Circular Container
            ECircularImage(
              imageUrl: EImages.clothIcon,
              backgroundColor: EColors.transparent,
              overlayColor: dark ? EColors.white : EColors.black,
            ),

            // Space in btw
            SizedBox(width: ESizes.spaceBtwItems / 2),

            /// --- Text
            // Need to wrap as the text might get long
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EBrandTitleTextWithVerifiedIcon(
                  title: "Nike",
                  brandTextSizes: TextSizes.large,
                ),

                // brand description or other info
                Text(
                  '256 Products',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
