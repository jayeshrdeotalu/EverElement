import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_app/features/shop/screens/home/home_screen.dart';

class ENavigationController extends GetxController{ // Similar to what we created for the onboarding screens
  final Rx<int> selectedIndex = 0.obs; // This variable is also called as observable

  // List of containers corresponding to the navigation bar
  final screens = [EHomeScreen(),
    Container(color: Colors.blue,),
    Container(color: Colors.orange,),
    Container(color: Colors.purple,),
  ];
}