import 'package:flutter/material.dart';

import '../../../../utlis/constants/colors.dart';
import '../../../../utlis/constants/sizes.dart';
import '../../custom_shapes/containers/rounded_container.dart';

class ESaleTagWidget extends StatelessWidget {
  const ESaleTagWidget({super.key, required this.discountText});

  final String discountText;

  @override
  Widget build(BuildContext context) {
    return ERoundedContainer(
      backGroundColor: EColors.secondary.withValues(alpha: 0.8),
      radius: ESizes.sm,
      padding: const EdgeInsets.symmetric(
        horizontal: ESizes.sm,
        vertical: ESizes.xs,
      ),
      child: Text(
        discountText,
        style: Theme.of(
          context,
        ).textTheme.labelLarge!.apply(color: EColors.black),
      ),
    );
  }
}
