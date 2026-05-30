import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/saveaddress/controller/saveaddresscontroller.dart';
class Saveaddressbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Saveaddresscontroller>(
      Saveaddresscontroller(),
    );
  }
}
