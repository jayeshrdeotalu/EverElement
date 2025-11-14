import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/images/circular_image.dart';
import 'package:mobile_app/common/widgets/main_screen/primary_header_container.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

import '../../../../utlis/constants/image_strings.dart';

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
                  ),
                ],
              ),
            ),

            /// Body
          ],
        ),
      ),
    );
  }
}

class EUserProfileTile extends StatelessWidget {
  const EUserProfileTile({
    super.key, required this.title, required this.subtitle,
  });

  final String title, subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const ECircularImage(
        imageUrl: EImages.user,
        width: 50,
        height: 50,
        padding: EdgeInsetsGeometry.all(0),
      ),
      // Name
      title: Text(title, style: Theme.of(context).textTheme.headlineSmall!.apply(color: EColors.white),),
      // Discription / email / phone number
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium!.apply(color: EColors.white),),
      //
      trailing: IconButton(onPressed: (){}, icon: const Icon(Iconsax.edit), color: EColors.white,),
    );
  }
}
