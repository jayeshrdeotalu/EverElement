import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import '../../../utlis/constants/colors.dart';
import '../custom_shapes/containers/circular_container.dart';
import '../custom_shapes/containers/curved_edges_widgets.dart';

class EPrimaryHeaderContainer extends StatelessWidget {
  const EPrimaryHeaderContainer({
    super.key, required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ECurvedEdgeWidget(
      widgetToClip: Container(
        color: EColors.primary,
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: ESizes.primaryHeaderContainerHeight,
          child: Stack(
            children: [
              // Circular container first
              Positioned(top: -150, right: -250, child: ECircularContainer(backgroundColor: EColors.textWhite.withValues(alpha: 0.1),)),
              Positioned(top: 100, right: -300, child: ECircularContainer(backgroundColor: EColors.textWhite.withValues(alpha: 0.1),)),
              child,
            ],
          ),
        ),
      ),
    );
  }
}