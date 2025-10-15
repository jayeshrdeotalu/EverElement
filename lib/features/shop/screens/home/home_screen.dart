import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/custom_shapes/Widgets/curved_edges.dart';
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
            ClipPath(
              clipper: ECustomCurvedEdges(),
              child: Container(
                color: EColors.primary,
                padding: const EdgeInsets.all(0),
                child: SizedBox(
                  height: 400,
                  child: Stack(
                    children: [
                      // Circular container first
                      Positioned(top: -150, right: -250, child: ECircularContainer(backgroundColor: EColors.textWhite.withValues(alpha: 0.1),)),
                      Positioned(top: 100, right: -300, child: ECircularContainer(backgroundColor: EColors.textWhite.withValues(alpha: 0.1),)),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
