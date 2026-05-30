import 'dart:developer';

import 'package:get/get.dart';

class Onboardingcontroller extends GetxController {
  var selectedIndex = 0.obs; // 0 = Login, 1 = Signup

  void selectTab(int index) {
    selectedIndex.value = index;
  }
  @override
  void onInit() {
    super.onInit();
  }
}
