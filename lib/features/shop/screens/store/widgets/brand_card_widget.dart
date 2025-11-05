import 'package:flutter/material.dart';
import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../common/widgets/images/circular_image.dart';
import '../../../../../common/widgets/texts/brand_title_text_with_verified_icon.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/enums.dart';
import '../../../../../utlis/constants/image_strings.dart';
import '../../../../../utlis/constants/sizes.dart';


class EBrandCardWidget extends StatelessWidget {
  const EBrandCardWidget({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: ERoundedContainer(
        padding: EdgeInsetsGeometry.all(ESizes.sm),
        showBorder: true,
        backGroundColor: EColors.transparent,
        child: Row(
          children: [
            /// Brand Icon in Circular Container
            ECircularImage(
              imageUrl: EImages.clothIcon,
              backgroundColor: EColors.transparent,
              overlayColor: dark ? EColors.white : EColors.black,
            ),

            // Space in btw
            SizedBox(width: ESizes.spaceBtwItems / 2),

            /// --- Text
            // Need to wrap as the text might get long
            // Wrapped with expanded to allow overflow measures
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,  // To make the text at centre of the coloumn
                children: [
                  EBrandTitleTextWithVerifiedIcon(
                    title: "Nike",
                    brandTextSizes: TextSizes.large,
                  ),

                  // brand description or other info
                  Text(
                    '256 Products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}