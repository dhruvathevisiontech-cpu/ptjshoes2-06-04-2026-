import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/editaddress/controller/editaddresscontroller.dart';
class Editaddressbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Editaddresscontroller>(
      Editaddresscontroller(),
    );
  }
}
