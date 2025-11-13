import 'package:flutter/material.dart';
import '../../../../../utlis/constants/sizes.dart';
import 'brand_showcase_widget.dart';

class ECategoryTabWidget extends StatelessWidget {
  const ECategoryTabWidget({
    super.key, required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(ESizes.defaultSpace),
      child: Column(
        children: [
          EBrandShowcaseWidget(
            images: images,
          ),
        ],
      ),
    );
  }
}