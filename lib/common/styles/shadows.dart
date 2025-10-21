import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';

class EShadowStyle {

  static final verticalProductShadow = BoxShadow(
    color: EColors.darkerGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2)
  );


  static final horizontalProductShadow = BoxShadow(
      color: EColors.darkerGrey.withValues(alpha: 0.1),
      blurRadius: 50,
      spreadRadius: 7,
      offset: const Offset(0, 2)
  );
}