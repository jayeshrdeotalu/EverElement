import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:mobile_app/common/widgets/image_text/image_text.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:mobile_app/features/shop/screens/home/widgets/home_categories.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import '../../../../common/widgets/main_screen/primary_header_container.dart';
import '../../../../common/widgets/search_bar_container/search_bar_container.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utlis/constants/image_strings.dart';
import 'package:get/get.dart';

class EHomeScreen extends StatelessWidget {
  const EHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header widget
            // In the home screen, the first we create is a background shapes,
            // This are the custom shapes which make the ui more intitive
            EPrimaryHeaderContainer(
              child: Column(
                children: [
                  /// App Bar Widget
                  const EHomeAppBar(),

                  // Space between sections
                  SizedBox(height: ESizes.spaceBtwSections),

                  /// Search Bar Widget
                  ESearchBarContainer(
                    placeholder: "Search in Store",
                    icon: Iconsax.search_normal,
                  ),

                  // Space between sections
                  SizedBox(height: ESizes.spaceBtwSections),

                  /// Categories (horizontal list view)
                  // Need padding on the left side but not at the right side.
                  // This section contains a heading , with view all button(optional) on the right side
                  EHomeCategories(),
                ],
              ),
            ),

            /// Banner Slider.
            Padding(
              padding: const EdgeInsets.all(ESizes.defaultSpace),
              child: ERoundedImage(imageUrl: EImages.bannerImage1,),
            ),
          ],
        ),
      ),
    );
  }
}

class ERoundedImage extends StatelessWidget {
  const ERoundedImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.isNetworkImage = false,
    this.border,
    this.backgroundColor = EColors.light,
    this.fit = BoxFit.contain,
    this.padding,
    this.onPressed,
    this.borderRadius = ESizes.md,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius, isNetworkImage;
  final BoxBorder? border;
  final Color backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onPressed;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      // First need a container to apply all the style properties.
      // eg. border or box shadow.
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          borderRadius: BorderRadius.circular(borderRadius),
          color: backgroundColor,
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadiusGeometry.circular(ESizes.md)
              : BorderRadiusGeometry.zero,
          child: Image(
            image: isNetworkImage
                ? NetworkImage(imageUrl)
                : AssetImage(imageUrl) as ImageProvider,
            fit: fit, // To fit the image in container properly
          ),
        ),
      ),
    );
  }
}
