/// Contains Spocing Style for General Screen

// We will be needing a fixed, commonly used screen style...which will be use as spacing/padding style

import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';

class ESpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: ESizes.appBarHeight,
    left: ESizes.defaultSpace,
    right: ESizes.defaultSpace,
    bottom: ESizes.defaultSpace,
  );
}