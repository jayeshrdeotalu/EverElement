import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(), // Temporary... will be replaced with custom appbar...it adds back arrow by default

      body: SingleChildScrollView(

        child: Column(
          
          /// Title
          children: [
            Text(ETexts.signupTitle)
          ],
        ),
      ),
    );
  }
}
