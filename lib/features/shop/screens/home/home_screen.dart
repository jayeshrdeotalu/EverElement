import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';
import '../../../../common/widgets/custom_shapes/containers/curved_edges_widgets.dart';
import '../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../common/widgets/main_screen/primary_header_container.dart';
import '../../../../utlis/constants/colors.dart';

class EHomeScreen extends StatelessWidget {
  const EHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header widget
            // In the home screen, the first we create is a background shapes,
            // This are the custom shapes which make the ui more intitive
            EPrimaryHeaderContainer(
              child: Column(
                children: [
                  EAppBar(
                    // Title will contain a coloum, containing the welcome messages.
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start ,
                      children: [
                        Text(ETexts.homeAppBarTitle, style: Theme.of(context).textTheme.labelMedium!.apply(color: EColors.grey),),
                        Text(ETexts.homeAppBarSubTitle, style: Theme.of(context).textTheme.titleSmall!.apply(color: EColors.white),),
                      ],
                    ),
                    /// Action buttons in thr appbar
                    actions: [
                      /// Card Menu
                      // To make a cart menu, we will be needing a stack property to stack icons.
                      Stack(
                        children: [
                          IconButton(onPressed: (){}, icon: Icon(Iconsax.shopping_bag), color: EColors.white,),
                          // To add a count, we will be creating circular container with the count inside.
                          Positioned(
                            right: 0,
                            child: Container(
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                color: EColors.black.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(100)
                              ),
                              child: Text('2', textAlign: TextAlign.center,), // TODO: Make the numbering dynamic
                            ),
                          )
                        ],
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
