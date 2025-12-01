import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../../utlis/constants/colors.dart';

class ERatingBarIndicator extends StatelessWidget {
  const ERatingBarIndicator({
    super.key, required this.rating,  this.itemSize = 20,
  });

  final double rating, itemSize;

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
        rating: rating,
        itemSize: itemSize,
        itemCount: 5,
        unratedColor: EColors.grey,
        itemBuilder: (_, __) => Icon(Iconsax.star1, color: EColors.primary,));
  }
}