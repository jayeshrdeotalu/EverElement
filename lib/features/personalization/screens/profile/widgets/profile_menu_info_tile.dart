import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utlis/constants/sizes.dart';

class EProfileMenuInfoTile extends StatelessWidget {
  const EProfileMenuInfoTile({
    super.key,
    required this.title,
    required this.value,
    this.onPressed,
    this.icon = Iconsax.arrow_right_34,
  });

  final String title, value;
  final VoidCallback? onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: ESizes.spaceBtwItems / 1.5,
        ),
        child: Row(
          children: [
            // Using Flex widget to push widgets to the ends
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 5,
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(child: Icon(icon, size: 18)),
          ],
        ),
      ),
    );
  }
}
