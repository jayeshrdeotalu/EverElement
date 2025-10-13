import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';

import '../../../../common/widgets/custom_shapes/containers/circular_container.dart';

class EHomeScreen extends StatelessWidget {
  const EHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // In the home screen, the first we create is a background shapes,
            // This are the custom shapes which make the ui more intutive
            Container(
              color: EColors.primary,
              padding: const EdgeInsets.all(0),
              child: Stack(
                children: [
                  // Circular container first
                  ECircularContainer(backgroundColor: EColors.textWhite.withValues(alpha: 0.1),),
                  ECircularContainer(backgroundColor: EColors.textWhite.withValues(alpha: 0.1),),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
