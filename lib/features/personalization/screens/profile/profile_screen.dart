import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/images/circular_image.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
import 'package:mobile_app/features/personalization/screens/profile/widgets/profile_menu_info_tile.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

// Profile screen will be divided into two sections.
// first: The profile information : Name and other things
// Second: The profile and other settings

class EProfileScreen extends StatelessWidget {
  const EProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EAppBar(showBackArrow: true, title: Text("Profile")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
          child: Column(
            children: [
              /// Profile Picture
              // Wrapping it with the Sized box for full width and centre
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    ECircularImage(
                      imageUrl: EImages.user,
                      height: 80,
                      width: 80,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(ETexts.changeYourProfilePicture),
                    ),
                  ],
                ),
              ),

              // Space btw sections
              SizedBox(height: ESizes.spaceBtwSections),

              /// Details
              // Add a divider first
              Divider(),

              // Space btw items
              SizedBox(height: ESizes.spaceBtwItems),

              // Section Heading
              ESectionHeading(
                heading: "Profile Information",
                showActionButton: false,
              ),

              // Space btw items
              SizedBox(height: ESizes.spaceBtwItems),

              EProfileMenuInfoTile(title: "Name", value: "Jayesh Deotalu"),
              EProfileMenuInfoTile(title: "Username", value: "jayeshrdeotalu"),
              EProfileMenuInfoTile(title: "Github", value: "jayeshrdeotalu"),

              // Divider
              SizedBox(height: ESizes.spaceBtwItems),
              Divider(),
              SizedBox(height: ESizes.spaceBtwItems),

              // Section heading and other tiles
              ESectionHeading(
                heading: "Personal Information",
                showActionButton: false,
              ),

              EProfileMenuInfoTile(
                title: "User ID",
                value: "46575",
                icon: Iconsax.copy,
              ),
              EProfileMenuInfoTile(
                title: "E-mail",
                value: "jayeshrdeotalu@gmail.com",
              ),
              EProfileMenuInfoTile(
                title: "Phone Number",
                value: "1648465145678",
              ),
              EProfileMenuInfoTile(title: "Gender", value: "Male"),
              EProfileMenuInfoTile(title: "Date of Birth", value: "30 Sep"),

              // Space btw items
              SizedBox(height: ESizes.spaceBtwItems),

              // Deactivate Account Button
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: EColors.lightGrey,
                  ),
                  child: Text(
                    "Deactivate Account",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
