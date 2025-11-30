import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/features/shop/screens/product_reviews/widgets/ratings_progress_indicator.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:mobile_app/utlis/device/device_utility.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

import '../../../../utlis/constants/colors.dart';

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

              Row(
                children: [
                  Expanded(flex: 3, child: Text('4.8', style: Theme.of(context).textTheme.displayLarge,)),

                  Expanded(flex: 7, child: Column(
                    children: [
                      ERatingProgressIndicator(text: '5', value: 1.0,),
                      ERatingProgressIndicator(text: '4', value: 0.8,),
                      ERatingProgressIndicator(text: '3', value: 0.6),
                      ERatingProgressIndicator(text: '2', value: 0.4,),
                      ERatingProgressIndicator(text: '1', value: 0.2,), 
                    ],
                  ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}


