import 'package:flutter/material.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../../../utlis/device/device_utility.dart';
import '../../../../../utlis/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';
import '../../../controllers/onboarding/onboarding_controller.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final controller = OnBoardingController.instance;
    final dark = EHelperFunctions.isDarkMode(context);

    return Positioned(
      bottom: EDeviceUtils.getBottomNavigationBarHeight() + 25,
      right: ESizes.defaultSpace,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(shape: CircleBorder(), backgroundColor: dark? EColors.primary: EColors.black),
        onPressed: () => controller.nextPage(),
        child: const Icon(Iconsax.arrow_right_3),
      ),
    );
  }
}