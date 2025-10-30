import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class ECircularImage extends StatelessWidget {
  const ECircularImage({
    super.key,
    this.width = 56,
    this.height = 56,
    required this.imageUrl,
    this.isNetworkImage = false,
    this.backgroundColor,
    this.overlayColor,
    this.fit = BoxFit.cover,
    this.padding = const EdgeInsetsGeometry.all(ESizes.sm),
  });

  final double? width, height;
  final String imageUrl;
  final bool isNetworkImage;
  final Color? backgroundColor, overlayColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        // If image has no background color, then apply according to the theme
        color:
            backgroundColor ??
            (EHelperFunctions.isDarkMode(context)
                ? EColors.black
                : EColors.white),
        borderRadius: BorderRadius.circular(100),
      ),

      child: Center(
        child: Image(
          image: isNetworkImage
              ? NetworkImage(imageUrl)
              : AssetImage(imageUrl) as ImageProvider,
          fit: fit,
          color: overlayColor,
        ),
      ),
    );
  }
}
