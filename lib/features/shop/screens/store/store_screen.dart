import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/products/cart/cart_icon.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/helpers/helper_functions.dart';

class EStoreScreen extends StatelessWidget {
  const EStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      /// This screen is divided into two parts.
      /// 1. Search and Feature Brands window
      /// 2.  Categories and products.

      appBar: EAppBar(
        title: Text('Store'),
        actions: [
          /// Cart icon button
          ECartCounterIcon(onPressed: (){},)
        ],
      ),



    );
  }
}