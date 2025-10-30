import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utlis/constants/colors.dart';
import '../../../utlis/constants/sizes.dart';
import '../../../utlis/device/device_utility.dart';
import '../../../utlis/helpers/helper_functions.dart';

class ESearchBarContainer extends StatelessWidget {
  const ESearchBarContainer({
    super.key,
    required this.placeholder,
    this.icon = Iconsax.search_normal,
    this.showBackgroundColor = true,
    this.showBorder = true,
    this.onTap,
    this.padding = const EdgeInsetsGeometry.symmetric(
      horizontal: ESizes.defaultSpace,
    ),
  });

  final String placeholder;
  final IconData? icon;
  final bool showBackgroundColor, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: EDeviceUtils.getScreenWidth(context),
          padding: EdgeInsetsGeometry.all(ESizes.md),
          decoration: BoxDecoration(
            color: showBackgroundColor
                ? dark
                      ? EColors.dark
                      : EColors.light
                : EColors.transparent,
            borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
            border: showBorder ? Border.all(color: EColors.grey) : null,
          ),
          child: Row(
            children: [
              Icon(icon, color: EColors.darkerGrey),
              const SizedBox(width: ESizes.spaceBtwItems),
              Text(
                placeholder,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.apply(color: EColors.darkerGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
