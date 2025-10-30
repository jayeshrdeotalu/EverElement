import 'package:flutter/material.dart';

import '../../../utlis/constants/colors.dart';
import '../../../utlis/constants/sizes.dart';
import '../../../utlis/helpers/helper_functions.dart';
import '../custom_shapes/containers/circular_container.dart';

class EImageTextWidget extends StatelessWidget {
  const EImageTextWidget({
    super.key,
    required this.image,
    required this.imageTitle,
    this.textColor = EColors.white,
    this.backgroundColor,
    this.onTap,
  });

  final String image, imageTitle;
  final Color textColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    // wrapping the widget with gesture detector/ inkwell to make it clickable.
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: ESizes.spaceBtwItems),
        child: Column(
          children: [
            // Circular Icon
            ECircularContainer(
              height: ESizes.categoryIconSize,
              width: ESizes.categoryIconSize,
              padding: ESizes.sm,
              radius: ESizes.categoryIconSize,
              backgroundColor:
                  backgroundColor ?? (dark ? EColors.dark : EColors.white),
              child: Center(
                // Contains the image
                child: Image(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                  color: dark ? EColors.light : EColors.dark,
                ),
              ),
            ),

            // Space btw items
            SizedBox(height: ESizes.spaceBtwItems / 2),

            // text below the icon
            // Need to wrap the text widget to sized box widget so that the text remain in fixed width
            SizedBox(
              width: ESizes.categoryIconSize - 1,
              child: Text(
                imageTitle,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.apply(color: textColor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
