import 'package:flutter/material.dart';
import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../../../utlis/helpers/helper_functions.dart';
import 'brand_card_widget.dart';

class EBrandShowcaseWidget extends StatelessWidget {
  const EBrandShowcaseWidget({
    super.key, required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
      child: Column(
        children: [
          /// Contains Top k brands and their Products(mixed)

          /// Brands
          ERoundedContainer(
            showBorder: true,
            borderColor: EColors.darkerGrey,
            backGroundColor: EColors.transparent,
            padding: EdgeInsetsGeometry.all(ESizes.md),
            margin: EdgeInsetsGeometry.only(bottom: ESizes.spaceBtwItems),
            child: Column(
              children: [
                /// Brand with Products Count
                EBrandCardWidget(showBorder: false),

                /// Brand Top 3 Products
                Row(
                  // Top 3 product Images
                  children: images
                      .map((image) => BrandTopProductImagesWidget(brandImage: image))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BrandTopProductImagesWidget extends StatelessWidget {
  const BrandTopProductImagesWidget({super.key, required this.brandImage});

  final String brandImage;

  @override
  Widget build(BuildContext context) {
    final bool dark = EHelperFunctions.isDarkMode(context);

    return Expanded(
      child: ERoundedContainer(
        height: 100,
        backGroundColor: dark ? EColors.darkerGrey : EColors.light,
        margin: const EdgeInsetsGeometry.only(right: ESizes.sm),
        padding: EdgeInsetsGeometry.all(ESizes.md),
        child: Image(image: AssetImage(brandImage), fit: BoxFit.contain),
      ),
    );
  }
}