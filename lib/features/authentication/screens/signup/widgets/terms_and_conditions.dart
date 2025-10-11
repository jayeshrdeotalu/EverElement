import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/colors.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';

class ETermsAndCondition extends StatelessWidget {
  const ETermsAndCondition({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Expanded( // Wrapped it inside a expanded/flexiable widget due to overflowing text.
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '${ETexts.iAgreeTo} ',
              style: Theme.of(context).textTheme.bodySmall,
            ),

            TextSpan(
              text: '${ETexts.privacyPolicy} ',
              style: Theme.of(context).textTheme.bodyMedium!
                  .apply(
                color: dark
                    ? EColors.white
                    : EColors.primary,
                decoration: TextDecoration.underline,
                decorationColor: dark
                    ? EColors.white
                    : EColors.primary,
              ),
            ),

            TextSpan(
              text: '${ETexts.and} ',
              style: Theme.of(context).textTheme.bodySmall,
            ),

            TextSpan(
              text: '${ETexts.termsAndConditions} ',
              style: Theme.of(context).textTheme.bodyMedium!
                  .apply(
                color: dark
                    ? EColors.white
                    : EColors.primary,
                decoration: TextDecoration.underline,
                decorationColor: dark
                    ? EColors.white
                    : EColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}