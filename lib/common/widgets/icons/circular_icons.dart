import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class ECircularIcon extends StatelessWidget {
  const ECircularIcon({
    super.key,
    this.width,
    this.height,
    this.size,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
    required this.onPressed,
  });

  final double? width, height, size;
  final IconData icon;
  final Color? iconColor, backgroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor == null
            ? EHelperFunctions.isDarkMode(context)
                  ? EColors.dark.withValues(alpha: 0.8)
                  : EColors.light.withValues(alpha: 0.8)
            : backgroundColor!,
        borderRadius: BorderRadiusGeometry.circular(100),
      ),

      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: iconColor, size: size),
      ),
    );
  }
}
