import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';

class ERoundedContainer extends StatelessWidget {
  const ERoundedContainer({
    super.key,
    this.width,
    this.height,
    this.radius = ESizes.cardRadiusLg,
    this.showBorder = false,
    this.backGroundColor = EColors.white,
    this.borderColor = EColors.borderPrimary,
    this.padding,
    this.margin,
    this.child,
  });

  final double? width, height, radius;
  final bool showBorder;
  final Color backGroundColor, borderColor;
  final EdgeInsetsGeometry? padding, margin;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backGroundColor,
        borderRadius: BorderRadiusGeometry.circular(radius!),
        border: showBorder ? Border.all(color: borderColor) : null,
      ),

      child: child,
    );
  }
}
