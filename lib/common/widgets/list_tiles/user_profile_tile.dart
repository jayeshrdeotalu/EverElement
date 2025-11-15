import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../images/circular_image.dart';
import '../../../utlis/constants/colors.dart';
import '../../../utlis/constants/image_strings.dart';

class EUserProfileTile extends StatelessWidget {
  const EUserProfileTile({
    super.key, required this.title, required this.subtitle, this.onPressed,
  });

  final String title, subtitle;
  final VoidCallback? onPressed;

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
      // Description / email / phone number
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium!.apply(color: EColors.white),),
      //
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit), color: EColors.white,),
    );
  }
}