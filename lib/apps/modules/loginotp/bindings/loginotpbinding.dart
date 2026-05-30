import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/loginotp/controller/loginotpcontroller.dart';

class Loginotpbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Loginotpcontroller>(
      Loginotpcontroller(),
    );
  }
}
