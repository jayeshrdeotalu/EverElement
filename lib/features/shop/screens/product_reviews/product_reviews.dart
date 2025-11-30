import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/features/shop/screens/product_reviews/widgets/overall_product_ratings.dart';
import 'package:mobile_app/features/shop/screens/product_reviews/widgets/ratings_progress_indicator.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';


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


            ],
          ),
        ),
      ),
    );
  }
}


