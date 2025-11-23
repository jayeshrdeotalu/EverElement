import 'package:flutter/material.dart';
import '../../../../../common/widgets/images/circular_image.dart';
import '../../../../../common/widgets/products/product_cards/sale_tag_widget.dart';
import '../../../../../common/widgets/texts/brand_title_text_with_verified_icon.dart';
import '../../../../../common/widgets/texts/product_price.dart';
import '../../../../../common/widgets/texts/product_title.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/enums.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../../../utlis/helpers/helper_functions.dart';

class EProductMetadata extends StatelessWidget {
  const EProductMetadata({
    super.key,
    required this.discountText,
    required this.mrpText,
    required this.priceText,
    required this.productTitle,
    required this.stockStatusText,
    required this.brandTitle,
    required this.brandImageURL,
  });

  final String discountText,
      mrpText,
      priceText,
      productTitle,
      stockStatusText,
      brandTitle,
      brandImageURL;

  @override
  Widget build(BuildContext context) {
    final bool isDark = EHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      // This Contains Product Metadata
      children: [
        /// Price and Discount
        Row(
          children: [
            // Sale/Discount Tag
            ESaleTagWidget(discountText: discountText),

            SizedBox(width: ESizes.spaceBtwItems),

            // MRP and Actual price
            EProductPriceText(price: mrpText, lineThrough: true),
            SizedBox(width: ESizes.spaceBtwItems),
            EProductPriceText(price: priceText, isTitleBold: true),
          ],
        ),

        SizedBox(height: ESizes.spaceBtwItems / 1.5),
        // Product Title
        EProductTitleText(title: productTitle, isTitleBold: true),
        SizedBox(height: ESizes.spaceBtwItems / 1.5),

        // Stock Status
        Row(
          children: [
            EProductTitleText(title: "Status"),
            SizedBox(width: ESizes.spaceBtwItems),
            Text(
              stockStatusText,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),

        SizedBox(height: ESizes.spaceBtwItems / 1.5),

        // Brand
        Row(
          children: [
            ECircularImage(
              height: 32,
              width: 32,
              overlayColor: isDark ? EColors.white : EColors.black,
              imageUrl: brandImageURL,
            ),
            EBrandTitleTextWithVerifiedIcon(
              title: brandTitle,
              brandTextSizes: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
