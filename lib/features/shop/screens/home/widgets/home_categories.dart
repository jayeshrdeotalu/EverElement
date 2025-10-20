import 'package:flutter/material.dart';
import '../../../../../common/widgets/image_text/image_text.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utlis/constants/colors.dart';
import '../../../../../utlis/constants/image_strings.dart';
import '../../../../../utlis/constants/sizes.dart';

class EHomeCategories extends StatelessWidget {
  const EHomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Need padding on the left side but not at the right side.
      // This section contains a heading , with view all button(optional) on the right side
      padding: const EdgeInsets.only(left: ESizes.defaultSpace),
      child: Column(
        children: [
          ESectionHeading(
            heading: 'Popular Categories',
            showActionButton: false,
            textColor: EColors.white,
          ),

          // Space between items
          SizedBox(height: ESizes.spaceBtwItems),

          // Horizontal list view for categories
          // we can use listview widget, but since we will need to fetch the data from the backend,
          // we will be using a builder , which can easily fetch the data from backend.
          // for now it will take from the local storage.
          SizedBox(
            height: 80,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 6, // TODO: make the count dynamic.
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index,) // _ : context of the item builder, since we don't need it for.
              {
                // This contains a Logo/Icon and the text at the bottom.
                return EImageTextWidget(
                  image: EImages.electronicsIcon,
                  imageTitle: 'Electronics',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}