import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';
import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';

class ESingleAddressCard extends StatelessWidget {
  const ESingleAddressCard({super.key, required this.selectedAddress});

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final bool isDark = EHelperFunctions.isDarkMode(context);

    return ERoundedContainer(
      padding: EdgeInsets.all(ESizes.md),
      width: double.infinity,
      showBorder: true,
      backGroundColor: selectedAddress
          ? EColors.primary.withValues(alpha: 0.5)
          : EColors.transparent,
      borderColor: selectedAddress
          ? EColors.transparent
          : isDark
          ? EColors.darkerGrey
          : EColors.grey,
      margin: const EdgeInsets.only(bottom: ESizes.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle5 : null,
              color: selectedAddress
                  ? isDark
                        ? EColors.light
                        : EColors.dark.withValues(alpha: 0.7)
                  : null,
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Name of the person',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: ESizes.sm/2,),
              
              /// Ph number
              Text('3344556645', maxLines: 1, overflow: TextOverflow.ellipsis,),
              const SizedBox(height: ESizes.sm/2,),
              
              /// Address
              Text('khgkhghfshfshfsfsafsaf slfsalf, shfiwerhrhwr, kufhrhrf', softWrap: true,),
            ],
          ),
        ],
      ),
    );
  }
}
