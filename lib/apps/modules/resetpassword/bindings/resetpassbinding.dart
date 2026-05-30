import 'package:get/get.dart';

import '../controller/resetpasscontroller.dart';

class Resetpassbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Resetpasscontroller>(
      Resetpasscontroller(),
    );
  }
}
