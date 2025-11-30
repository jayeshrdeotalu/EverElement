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
import 'package:mobile_app/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_image_slider.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_metadata.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/product_variation_and_attributes.dart';
import 'package:mobile_app/features/shop/screens/products_details/widgets/ratings_and_share_button_widget.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/enums.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import 'package:readmore/readmore.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/chips/choice_chips.dart';

class EProductDetails extends StatelessWidget {
  const EProductDetails({super.key});

  /// This screen will contain:
  ///  1. Body
  ///  2. Bottom Navigation

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      bottomNavigationBar: EBottomAddToCartWidget(),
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
              EProductVariationAndAttributes(),

              SizedBox(height: ESizes.spaceBtwItems),

              /// Checkout Button
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.all(ESizes.md),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("Checkout"),
                  ),
                ),
              ),
              SizedBox(height: ESizes.spaceBtwItems,),

              /// Description
              ESectionHeading(heading: "Description", showActionButton: false,),
              // Read more widget to add description
              ReadMoreText(
                " This is a example text! This is a example text! This is a example text! This is a example text! This is a example text! This is a example text! This is a example text!This is a example text!",
                trimLines: 2,
                trimMode: TrimMode.Line,
                trimCollapsedText: 'Show more',
                trimExpandedText: 'Less',
                moreStyle: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w800),
                lessStyle: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w800),
              ),
            SizedBox(height: ESizes.spaceBtwItems,),

            /// Reviews
                  /// Divider
                  Divider(),
                  SizedBox(height: ESizes.spaceBtwItems,),

                   /// Reviews heading and Action Button
                  InkWell(
                    onTap: () => Get.to(() => EProductReviews()),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ESectionHeading(heading: 'Reviews(299)', showActionButton: false, onPressed: (){},),
                        IconButton(onPressed: () => Get.to(() => EProductReviews()), icon: Icon(Iconsax.arrow_right_3))
                      ],
                    ),
                  ),
          ],
        ),
      ),
      ],
    ),)
    ,
    );
  }
}
