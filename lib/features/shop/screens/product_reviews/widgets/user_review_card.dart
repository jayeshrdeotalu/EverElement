import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:mobile_app/common/widgets/products/ratings/rating_bar_indicator.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import 'package:readmore/readmore.dart';

class EUserReviewCard extends StatelessWidget {
  const EUserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark = EHelperFunctions.isDarkMode(context);

    return Column(
      children: [

        /// List of Reviews

        /// Rating Bar Ind icator, Followed by data
        /// Review
        /// Replis
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          /// Username and Profile
          children: [
            Row(children: [
              CircleAvatar(backgroundImage: AssetImage(EImages.user),),
              const SizedBox(width: ESizes.spaceBtwItems,),
              Text('Jayesh Deotalu', style: Theme.of(context).textTheme.titleLarge,)
            ],),
            
            IconButton(onPressed: (){}, icon: Icon(Iconsax.more))
          ],
        ),
        const SizedBox(height: ESizes.spaceBtwItems,),
        /// Review
        Row(children: [
          ERatingBarIndicator(rating: 4),
          SizedBox(width: ESizes.spaceBtwItems,),
          /// Date
          Text('1 Dec 2025', style: Theme.of(context).textTheme.bodyMedium,),
        ],),

        /// Discription
        ReadMoreText(
          'ksfksfshfkshfksfhkfhfhjsdfvsejfgweirfsifvgsafv sfukhfksfhsekofhweifheifhefhefhefhsefhsfhskdgvbxdkfskfdskfweofj',
          trimLines: 1,
          trimMode: TrimMode.Line,
          trimExpandedText: ' show less ',
          trimCollapsedText: ' show more',
          moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: EColors.primary),
          lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: EColors.primary),
        ),

        const SizedBox(height: ESizes.spaceBtwItems,),

        /// Company Review
        ERoundedContainer(
          backGroundColor: isDark? EColors.darkerGrey: EColors.grey,
          child: Padding(padding: EdgeInsets.all(ESizes.md),
          child: Column(children: [
            /// Company Name and date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Samsung', style: Theme.of(context).textTheme.bodyLarge,),
                Text('1 Dec 2025', style: Theme.of(context).textTheme.bodyMedium,),
              ],
            ),
            const SizedBox(height: ESizes.spaceBtwItems,),
            /// Replay
            ReadMoreText(
              'ksfksfshfkshfksfhkfhfhjsdfvsejfgweirfsifvgsafv sfukhfksfhsekofhweifheifhefhefhefhsefhsfhskdgvbxdkfskfdskfweofj',
              trimLines: 1,
              trimMode: TrimMode.Line,
              trimExpandedText: ' show less ',
              trimCollapsedText: ' show more',
              moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: EColors.primary),
              lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: EColors.primary),
            ),
          ],),),
        )
        
      ],
    );
  }
}
