import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/enums.dart';

import '../../../utlis/constants/colors.dart';
import '../../../utlis/constants/sizes.dart';
import 'brand_title_text.dart';

class EBrandTitleTextWithVerifiedIcon extends StatelessWidget {
  const EBrandTitleTextWithVerifiedIcon({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.textColor,
    this.iconColor = EColors.primary,
    this.textAlign = TextAlign.center,
    this.brandTextSizes = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign textAlign;
  final TextSizes brandTextSizes;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Brand Name
        Flexible(
          child: EBrandTitleText(
            title: title,
            textColor: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSizes: brandTextSizes,
          ),
        ),

        // Space between
        const SizedBox(width: ESizes.xs),

        // Brand Logo
        const Icon(
          Iconsax.verify5,
          color: EColors.primary,
          size: ESizes.iconXs,
        ),
      ],
    );
  }
}
