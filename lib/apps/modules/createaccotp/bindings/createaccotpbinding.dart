import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/createaccotp/controller/createaccotpcontroller.dart';

class Createaccotpbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Createaccotpcontroller>(
      Createaccotpcontroller(),
    );
  }
}
