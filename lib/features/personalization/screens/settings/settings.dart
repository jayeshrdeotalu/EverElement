import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/list_tiles/setting_menu_tile.dart';
import 'package:mobile_app/common/widgets/main_screen/primary_header_container.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
import 'package:mobile_app/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:mobile_app/features/personalization/screens/address/address.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import 'package:get/get.dart';
import '../profile/profile_screen.dart';

class ESettingScreen extends StatelessWidget {
  const ESettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            // We will use the custom shaped container for this.
            EPrimaryHeaderContainer(
              child: Column(
                children: [
                  // We will use a appbar for the titles as the primary container
                  // do not take the whole space on the available column.
                  EAppBar(
                    title: Text(
                      ETexts.account,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: EColors.white),
                    ), // Have fix background
                  ),

                  /// User Profile Card
                  // Using ListTile widget fot this
                  EUserProfileTile(
                    title: "Jayesh Deotalu",
                    subtitle: "Jayeshrdeotalu@gmail.com",
                    onPressed: () => Get.to(() => const EProfileScreen()),
                  ),

                  // Space between section
                  const SizedBox(height: ESizes.spaceBtwSections),
                ],
              ),
            ),

            /// Body
            // Add padding for the body
            Padding(
              padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
              child: Column(
                children: [
                  // Section Heading
                  const ESectionHeading(
                    heading: "Account Settings",
                    showActionButton: false,
                  ),

                  // Space btw section
                  const SizedBox(height: ESizes.spaceBtwItems),

                  //  Menu / Options of the settings
                  ESettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: "My Addresses",
                    subtitle: "Set shopping delivery address",
                    onTap: () => Get.to(() => const EUserAddressScreen()),
                  ),
                  const ESettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: "My Cart",
                    subtitle: "Add, remove and move to checkout",
                  ),
                  const ESettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: "Bank Account",
                    subtitle: "Bank accounts and related settings",
                  ),
                  const ESettingsMenuTile(
                    icon: Iconsax.discount_shape,
                    title: "My Coupons",
                    subtitle: "View all discount and available offers",
                  ),
                  const ESettingsMenuTile(
                    icon: Iconsax.notification,
                    title: "Notifications",
                    subtitle: "View notification settings",
                  ),
                  const ESettingsMenuTile(
                    icon: Iconsax.security_card,
                    title: "Account Privacy",
                    subtitle: "Manage data usage and connected accounts",
                  ),

                  // Space between sections
                  const SizedBox(height: ESizes.spaceBtwSections),

                  // App Settings
                  ESectionHeading(
                    heading: "App Settings",
                    showActionButton: false,
                  ),

                  // space between items
                  const SizedBox(height: ESizes.spaceBtwItems),

                  const ESettingsMenuTile(
                    icon: Iconsax.document_upload,
                    title: "Load Data",
                    subtitle: "Upload data to the Cloud Firebase",
                  ),
                  ESettingsMenuTile(
                    icon: Iconsax.location,
                    title: "Geolocation",
                    subtitle: "Set recommendation based on location",
                    trailing: Switch(value: true, onChanged: (value) {}, activeTrackColor: EColors.primary, inactiveTrackColor: EColors.primary.withValues(alpha: 0.4),),
                  ),
                  ESettingsMenuTile(
                    icon: Iconsax.security_user,
                    title: "Safe Mode",
                    subtitle: "Turn on safe mode",
                    trailing: Switch(value: false, onChanged: (value) {}, activeTrackColor: EColors.primary, inactiveTrackColor: EColors.primary.withValues(alpha: 0.4),),
                  ),
                  ESettingsMenuTile(
                    icon: Iconsax.image,
                    title: "HD Image Quality",
                    subtitle: "Set image quality to be seen",
                    trailing: Switch(value: false, onChanged: (value) {}, activeTrackColor: EColors.primary, inactiveTrackColor: EColors.primary.withValues(alpha: 0.4),),
                  ),

                  // Space between sections
                  const SizedBox(height: ESizes.spaceBtwSections,),

                  /// Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(onPressed: (){}, child: const Text(ETexts.logout)),
                  ),

                  // Space to make bottom wider
                  const SizedBox(height: ESizes.spaceBtwSections * 2,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
