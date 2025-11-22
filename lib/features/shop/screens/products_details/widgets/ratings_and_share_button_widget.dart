import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/sizes.dart';

class ERatingAndShareWidget extends StatelessWidget {
  const ERatingAndShareWidget({
    super.key, required this.ratings, required this.numberOfReviews,
  });

  final String ratings;
  final String numberOfReviews;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        // This will contain : Ratings and number of reviews
        Row(
          children: [
            // Rating Icon
            const Icon(Iconsax.star5, color: EColors.amber, size: 24),

            // Space btw
            SizedBox(width: ESizes.spaceBtwItems / 2),

            // Ratings
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "$ratings ",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  TextSpan(text: '($numberOfReviews)'),
                ],
              ),
            ),
          ],
        ),

        // Share button
        IconButton(onPressed: () {}, icon: Icon(Iconsax.share, size: ESizes.iconMd,))
      ],
    );
  }
}