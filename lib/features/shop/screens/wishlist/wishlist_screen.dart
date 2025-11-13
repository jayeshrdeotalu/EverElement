import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/icons/circular_icons.dart';
import 'package:mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:mobile_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:mobile_app/features/shop/screens/home/home_screen.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:get/get.dart';

class EWishListScreen extends StatelessWidget {
  const EWishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EAppBar(
        title: Text(
          ETexts.wishlist,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          ECircularIcon(
            icon: Iconsax.add,
            onPressed: () => Get.to(const EHomeScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
          child: Column(children: [
            EGridLayout(itemCount: 8, itemBuilder: (_, index) => const EProductCardVertical()),
          ]),
        ),
      ),
    );
  }
}
