import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/features/shop/screens/cart/widgets/single_cart_card_widget.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

class ECartScreen extends StatelessWidget {
  const ECartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EAppBar(
        title: Text("Cart", style: Theme.of(context).textTheme.headlineMedium),
        showBackArrow: true,
      ),

      /// Removed scroll widget due to child scroll widget...
      body: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        // Using a List View Builder to create a List view.
        child: ListView.separated(
          shrinkWrap: true, // To make the widget take only required height.
          itemBuilder: (_, index) => const ESingleCartCardWidget(),
          separatorBuilder: (_, __) =>
              const SizedBox(height: ESizes.spaceBtwItems),
          itemCount: 12,
        ),
      ),

      /// Checkout Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        child: ElevatedButton(onPressed: (){}, child: Text("${ETexts.checkoutButtonText}  ₹225"),),
      ),
    );
  }
}
