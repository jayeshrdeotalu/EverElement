import 'package:flutter/material.dart';
import 'package:mobile_app/features/authentication/controllers/onboarding/onboarding_controller.dart';
import '../../../../../utlis/constants/sizes.dart';
import '../../../../../utlis/device/device_utility.dart';


class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = OnBoardingController.instance;

    return Positioned(
      top: EDeviceUtils.getAppBarHeight(),
      right: ESizes.defaultSpace,
      child: TextButton(onPressed: () => controller.skipPage(), child: const Text('Skip')),
    );
  }
}