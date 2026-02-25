import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:mobile_app/features/personalization/screens/address/widgets/add_new_address.dart';
import 'package:mobile_app/features/personalization/screens/address/widgets/single_address_widget.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

class EUserAddressScreen extends StatelessWidget {
  const EUserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const EAddNewAddressScreen()),
        backgroundColor: EColors.primary,
        child: const Icon(Iconsax.add, color: EColors.white),
      ),

      appBar: EAppBar(
        showBackArrow: true,
        title: Text(
          ETexts.addresses,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ESizes.defaultSpace),
          child: Column(children: [
              ESingleAddressCard(selectedAddress: false),
              ESingleAddressCard(selectedAddress: true),
          ]),
        ),
      ),
    );
  }
}
