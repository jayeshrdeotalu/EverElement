import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

import '../../../../../common/widgets/chips/choice_chips.dart';
import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../common/widgets/texts/product_price.dart';
import '../../../../../common/widgets/texts/product_title.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/sizes.dart';


class EProductVariationAndAttributes extends StatelessWidget {
  const EProductVariationAndAttributes({super.key});

  @override
  Widget build(BuildContext context) {

    final bool isDark = EHelperFunctions.isDarkMode(context);

    return Column(
      children: [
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
            ESectionHeading(heading: "Sizes", showActionButton: false,),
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
      ],
    );
  }
}
