import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/images/circular_image.dart';
import 'package:mobile_app/common/widgets/texts/section_heading.dart';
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
      appBar: EAppBar(
        showBackArrow: true,
        title: Text("Profile"),
      ),
       body: SingleChildScrollView(
         child: Padding(padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
         child: Column(
           children: [
             /// Profile Picture
             // Wrapping it with the Sized box for full width and centre
             SizedBox(
               width: double.infinity,
               child: Column(
                 children: [
                   ECircularImage(imageUrl: EImages.user, height: 80, width: 80,),
                   TextButton(onPressed: (){}, child: Text(ETexts.changeYourProfilePicture))
                 ],
               ),
             ),

             // Space btw sections
             SizedBox(height: ESizes.spaceBtwSections,),

             /// Details
             // Add a divider first
             Divider(),

             // Space btw items
             SizedBox(height: ESizes.spaceBtwItems,),

             // Section Heading
             ESectionHeading(heading: "Profile Information", showActionButton: false,),

             // Space btw items
             SizedBox(height: ESizes.spaceBtwItems,),

             EProfileMenuInfo(),

           ],
         ),),
       ),
    );
  }
}

class EProfileMenuInfo extends StatelessWidget {
  const EProfileMenuInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Using Flex widget to push widgets to the ends
        Expanded(flex: 3, child: Text("Name", style: Theme.of(context).textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis,)),
        Expanded(flex: 5,child: Text("Jayesh Deotalu", style: Theme.of(context).textTheme.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis,)),
        Expanded(child: const Icon(Iconsax.arrow_right_34, size: 18,)),
      ],
    );
  }
}