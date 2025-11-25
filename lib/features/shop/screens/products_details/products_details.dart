import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/curved_edges_widgets.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:mobile_app/common/widgets/icons/circular_icons.dart';
import 'package:mobile_app/common/widgets/images/circular_image.dart';
import 'package:mobile_app/common/widgets/images/rounded_rect_image.dart';
import 'package:mobile_app/common/widgets/products/product_cards/sale_tag_widget.dart';
import 'package:mobile_app/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:mobile_app/common/widgets/texts/product_price.dart';
import 'package:mobile_app/common/widgets/texts/product_title.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_image_slider.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_metadata.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/ratings_and_share_button_widget.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/enums.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

import '../../../../common/widgets/chips/choice_chips.dart';

class EProductDetails extends StatelessWidget {
  const EProductDetails({super.key});

  /// This screen will contain:
  ///  1. Body
  ///  2. Bottom Navigation

  @override
  Widget build(BuildContext context) {
    final isDark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product Image Slider
            EProductImageSlider(),

            /// Product Details
            Padding(
              padding: EdgeInsets.only(
                right: ESizes.defaultSpace,
                bottom: ESizes.defaultSpace,
                left: ESizes.defaultSpace,
              ),
              child: Column(
                children: [
                  /// Rating and share button
                  const ERatingAndShareWidget(
                    ratings: "5.0",
                    numberOfReviews: "189",
                  ),

                  /// Price, Title, Stock and Brand
                  EProductMetadata(
                    discountText: "25%",
                    mrpText: '250',
                    priceText: '200',
                    productTitle: 'Fair & Lovely',
                    stockStatusText: 'In Stock',
                    brandTitle: 'Nike',
                    brandImageURL: EImages.clothIcon,
                  ),

                  /// Attributes
                  Column(
                    // The reason to add Rounded container (Variations) and attributes together is to make sure the
                    // the variation changes with the corresponding attribute.
                    children: [
                      ERoundedContainer(
                        backGroundColor: isDark
                            ? EColors.darkerGrey
                            : EColors.grey,
                        padding: EdgeInsets.all(ESizes.md),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ESectionHeading(
                                  heading: "Variation",
                                  showActionButton: false,
                                ),
                                SizedBox(width: ESizes.spaceBtwItems),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        // Price Text
                                        EProductTitleText(title: "Price : "),
                                        SizedBox(
                                          width: ESizes.spaceBtwItems / 1.5,
                                        ),

                                        // Other price details
                                        EProductPriceText(
                                          price: '125',
                                          lineThrough: true,
                                        ),
                                        SizedBox(
                                          width: ESizes.spaceBtwItems / 1.5,
                                        ),
                                        EProductPriceText(price: '120'),
                                      ],
                                    ),

                                    Row(
                                      children: [
                                        EProductTitleText(title: "Stock : "),
                                        SizedBox(
                                          width: ESizes.spaceBtwItems / 1.5,
                                        ),
                                        Text(
                                          "In Stock",
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            SizedBox(height: ESizes.spaceBtwItems),

                            /// Variation Description
                            EProductTitleText(
                              title:
                                  'This is the description of the text, it can go upto 4 lines of code.',
                              maxLine: 4,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  /// Attributes
                  Column(
                    /// Contains the product general attributes like color, size, models etc.
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ESectionHeading(heading: "Colors", showActionButton: false,),
                      SizedBox(height: ESizes.spaceBtwItems / 2),

                      Wrap(
                        spacing: 8,
                        children: [
                              EChoiceChip(
                                text: "Green",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Blue",
                                selected: false,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Red",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Green",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Blue",
                                selected: false,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Red",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Green",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Blue",
                                selected: false,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Red",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Green",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Blue",
                                selected: false,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                              EChoiceChip(
                                text: "Red",
                                selected: true,
                                onSelected: (value) {},
                              ),
                              SizedBox(width: ESizes.md),
                            ],
                          ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    /// Contains the product general attributes like color, size, models etc.
                    children: [
                      ESectionHeading(heading: "Sizes"),
                      SizedBox(height: ESizes.spaceBtwItems / 2),

                      Wrap(
                        spacing: 8,
                        children: [
                          EChoiceChip(
                            text: "Sm",
                            selected: true,
                            onSelected: (value) {},
                          ),
                          SizedBox(width: ESizes.md),
                          EChoiceChip(
                            text: "Lg",
                            selected: false,
                            onSelected: (value) {},
                          ),
                          SizedBox(width: ESizes.md),
                          EChoiceChip(
                            text: "XL",
                            selected: true,
                            onSelected: (value) {},
                          ),
                          SizedBox(width: ESizes.md),
                          EChoiceChip(
                            text: "Sm",
                            selected: true,
                            onSelected: (value) {},
                          ),
                          SizedBox(width: ESizes.md),
                          EChoiceChip(
                            text: "Lg",
                            selected: false,
                            onSelected: (value) {},
                          ),
                          SizedBox(width: ESizes.md),
                          EChoiceChip(
                            text: "XL",
                            selected: true,
                            onSelected: (value) {},
                          ),
                          SizedBox(width: ESizes.md),
                        ],
                      ),
                    ],
                  ),

                  /// Checkout Button
                  /// Description
                  /// Reviews
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
