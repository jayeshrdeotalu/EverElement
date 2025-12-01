import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/features/shop/screens/product_reviews/widgets/overall_product_ratings.dart';
import 'package:mobile_app/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

import '../../../../common/widgets/products/ratings/rating_bar_indicator.dart';


class EProductReviews extends StatelessWidget {
  const EProductReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// appbar
      appBar: EAppBar(
        title: Text(ETexts.reviewsAndRatingsTitle),
        showBackArrow: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ETexts.reviewsAndRatingsSubTitle),

              /// Overall Product Ratings
              EOverallProductRatings(),
              SizedBox(height: ESizes.spaceBtwItems,),

              /// Ratings
              ERatingBarIndicator(rating: 4.3, itemSize: 30,),
              /// Total Ratings Count
              Text('12, 456', style: Theme.of(context).textTheme.bodySmall,),

              SizedBox(height: ESizes.spaceBtwSections,),

              EUserReviewCard(),
            ],
          ),
        ),
      ),
    );
  }
}




