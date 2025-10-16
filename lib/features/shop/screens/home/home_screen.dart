import 'package:flutter/material.dart';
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
            // In the home screen, the first we create is a background shapes,
            // This are the custom shapes which make the ui more intutive
            EPrimaryHeaderContainer(
              child: Column(
                children: [],
              ),
            )
          ],
        ),
      ),
    );
  }
}
