import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/image_strings.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../../../utlis/constants/text_strings.dart';


class ELoginDivider extends StatelessWidget {
  const ELoginDivider({super.key, required this.dark, required this.dividerText});

  final bool dark;
  final String dividerText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            color: dark ? EColors.lightGrey : EColors.darkGrey,
            thickness: ESizes.dividerThickness,
            indent: 60,
            endIndent: 5,
          ),
        ),

        /// Adding Text
        Text(
          dividerText,
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        Flexible(
          child: Divider(
            color: dark ? EColors.lightGrey : EColors.darkGrey,
            thickness: ESizes.dividerThickness,
            indent: 5,
            endIndent: 60,
          ),
        ),
      ],
    );
  }
}