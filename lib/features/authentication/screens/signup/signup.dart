import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_app/utlis/constants/sizes.dart';
import 'package:mobile_app/utlis/constants/text_strings.dart';


class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(), // Temporary... will be replaced with custom appbar...it adds back arrow by default

      body: SingleChildScrollView(

        child: Column(
          
          /// Title
          children: [
            Text(ETexts.signupTitle, style: Theme.of(context).textTheme.headlineMedium,),

            // Space btw
            const SizedBox(height: ESizes.spaceBtwSections,),

            /// Signup Form
            Form(child:
             Column(
               children: [
                 Row(
                   children: [
                     TextFormField(
                       expands: false,
                       decoration: const InputDecoration(
                         labelText: ETexts.firstName,
                         prefixIcon: Icon(Iconsax.user),
                       ),
                     )
                   ],
                 )
               ],
             ))
          ],
        ),
      ),
    );
  }
}
