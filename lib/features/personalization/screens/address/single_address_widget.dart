import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import '../../../../common/widgets/custom_shapes/containers/rounded_container.dart';

class ESingleAddressCard extends StatelessWidget {
  const ESingleAddressCard({super.key, required this.selectedAddress});

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {

    final bool isDark = EHelperFunctions.isDarkMode(context);

    return ERoundedContainer(
      width: double.infinity,
      showBorder: true,
      backGroundColor: selectedAddress? EColors.primary.withValues(alpha: 0.5) : EColors.transparent,
      borderColor: selectedAddress? EColors.transparent: isDark? EColors.darkerGrey: EColors.grey,
      margin: const EdgeInsets.only(bottom: ESizes.spaceBtwItems),
    );
  }
}
