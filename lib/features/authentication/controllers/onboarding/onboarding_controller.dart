import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_app/features/authentication/screens/login/login.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get instance => Get.find();

  /// Variables
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

/// Update current index when page scroll
  void updatePageIndicator(index) => currentPageIndex.value = index;

/// Jump to the specific dot selected page
  void dotNavigationClick(index){
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

/// Update current index & jump to next page
  void nextPage(){
    if(currentPageIndex.value == 2) {
      // The onboarding is complete and jump to login
      // Get.to(LoginScreen());
      Get.offAll(const ELoginScreen());
    } else{
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

/// update current index & jump to the last page
  void skipPage() {
    currentPageIndex.value = 2;
    pageController.jumpToPage(2); // Or the login screen...if we want
  }

}