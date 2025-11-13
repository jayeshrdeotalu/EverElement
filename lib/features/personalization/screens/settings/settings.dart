import 'package:flutter/material.dart';
import 'package:mobile_app/common/widgets/app_bar/app_bar.dart';
import 'package:mobile_app/common/widgets/main_screen/primary_header_container.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';


class ESettingScreen extends StatelessWidget {
  const ESettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            // We will use the custom shaped container for this.
            EPrimaryHeaderContainer(child: Column(
              children: [
                // We will use a appbar for the titles as the primary container
                // do not take the whole space on the available column.
                EAppBar(
                  title: Text(ETexts.account, style: Theme.of(context).textTheme.headlineMedium!.apply(color: EColors.primary),),
                )
              ],
            ),),
            /// Body
          ],
        ),
      ),
    );
  }
}
