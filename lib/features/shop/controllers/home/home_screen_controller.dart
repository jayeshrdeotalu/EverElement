import 'package:get/get.dart';


class EHomeController extends GetxController {

  // Create the instance of the controller
  static EHomeController get instance => Get.find();

  // Define the page index
  final Rx<int> carousalCurrentIndex = 0.obs;

  // Update the value of carousal index
  void updatePageIndicator(index){
    carousalCurrentIndex.value = index;
  }
}