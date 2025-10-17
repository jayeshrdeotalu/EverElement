import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/device/device_utility.dart';
import 'package:get/get.dart';

import '../../../utlis/constants/sizes.dart';

class EAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EAppBar({
    super.key,
    this.title,
    this.showBackArrow = false,
    this.leadingIcon,
    this.actions,
    this.leadingOnPressed,
  });

  final Widget? title; // To add the title to the app bar
  final bool showBackArrow; // To show and hide back arrow
  final IconData? leadingIcon; // TO add leading icon
  final List<Widget>? actions; // TO add actions to appbar
  final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: ESizes.defaultSpace),
      child: AppBar(
        automaticallyImplyLeading: false,
        // For the leading icon. if the show arrow button is true, will show the arrow button,
        // but if false, we will check if the icon/leading icon is passed as argument,
        // if true, will replace it with the back button else keep it null.
        leading: showBackArrow
            ? IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Iconsax.arrow_left),
              )
            : leadingIcon != null
            ? IconButton(
                onPressed: () => leadingOnPressed,
                icon: Icon(leadingIcon),
              )
            : null,
        title: title,
        actions: actions,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(EDeviceUtils.getAppBarHeight());
}
