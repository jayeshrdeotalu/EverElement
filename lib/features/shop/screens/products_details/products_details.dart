import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/custom_shapes/containers/curved_edges_widgets.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/image_strings.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';


class EProductDetails extends StatelessWidget {
  const EProductDetails({super.key});

  /// This screen will contain:
  ///  1. Body
  ///  2. Bottom Navigation

  @override
  Widget build(BuildContext context) {

    final isDark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product Image Slider

            // To design the product image, will be using clipped widget, which
            // We have created for home screen

            ECurvedEdgeWidget(widgetToClip: Container(
              color: isDark? EColors.darkerGrey: EColors.light,
              child: Stack(
                children: [
                  // All the widgets will be on the top of the main image
                  // Need image container of fixed size
                  Image(image: AssetImage(EImages.productImage1)),

                ],
              ),

            ))


            /// Product Details

          ],
        ),
      ),
    );
  }
}
