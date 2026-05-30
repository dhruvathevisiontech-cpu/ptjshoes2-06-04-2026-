import 'package:get/get.dart';

import '../controller/bottomnavigationcontroller.dart';

class BottomNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BottomNavController());
  }
}