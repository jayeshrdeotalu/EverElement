import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';


class ESignUpHeader extends StatelessWidget {
  const ESignUpHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        ETexts.signupTitle,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}

