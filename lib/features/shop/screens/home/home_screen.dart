import 'package:flutter/material.dart';
import '../../../../common/widgets/custom_shapes/Widgets/curved_edges_widgets.dart';
import '../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../utlis/constants/colors.dart';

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
            ECurvedEdgeWidget(
              widgetToClip: Container(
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
