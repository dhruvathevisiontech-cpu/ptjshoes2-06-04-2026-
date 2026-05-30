import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/login/controller/logincontroller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Logincontroller>(
      Logincontroller(),
    );
  }
}
