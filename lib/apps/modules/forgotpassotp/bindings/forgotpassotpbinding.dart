import 'package:get/get.dart';
import '../controller/forgotpassotpcontroller.dart';

class Forgotpassotpbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Forgotpassotpcontroller>(
      Forgotpassotpcontroller(),
    );
  }
}
