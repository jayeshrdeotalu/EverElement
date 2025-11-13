import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:mobile_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import '../../../../../utlis/constants/sizes.dart';
import 'brand_showcase_widget.dart';

/// This is the category tab widget/Screen Where all the widget visible on each category
/// will be added.

class ECategoryTabWidget extends StatelessWidget {
  const ECategoryTabWidget({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return ListView(
      // Make it non scrollable
      physics: NeverScrollableScrollPhysics(),
      // Shrink it
      shrinkWrap: true,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
          child: Column(
            children: [
              // Top Brand Showcase
              EBrandShowcaseWidget(images: images),
              // Space btw items
              SizedBox(height: ESizes.spaceBtwItems),

              // Section title to show most liked products
              ESectionHeading(
                heading: ETexts.categoryTabTopProductTitle,
                onPressed: () {},
              ),
              // Space btw items
              SizedBox(height: ESizes.spaceBtwItems),

              // Top Products will be display
              // Grid layout
              EGridLayout(
                itemCount: 4,
                itemBuilder: (_, index) => const EProductCardVertical(),
              ),

              // Adding extra space to make it more scrollable at the bottom
              SizedBox(height: ESizes.spaceBtwSections),
            ],
          ),
        ),
      ],
    );
  }
}
