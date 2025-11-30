import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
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

                  Expanded(
                    flex: 7,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded( flex: 1,child: Text('5', style: Theme.of(context).textTheme.bodyMedium,)),
                            Expanded(
                              flex: 11,
                              child: SizedBox(
                                width: EDeviceUtils.getScreenWidth(context) * 0.5,
                                child: LinearProgressIndicator(
                                  value: 0.5,
                                  minHeight: 11,
                                  backgroundColor: EColors.grey,
                                  valueColor: AlwaysStoppedAnimation(EColors.primary),
                                  borderRadius: BorderRadius.circular(7),

                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
