import 'package:get/get.dart';
import '../controller/forgotpasscontroller.dart';

class Forgotpassbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Forgotpasscontroller>(
      Forgotpasscontroller(),
    );
  }
}
