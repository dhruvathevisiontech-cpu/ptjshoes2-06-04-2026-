import 'package:get/get.dart';
import '../controller/add_addresscontroller.dart';
class AddAddressbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AddAddresscontroller>(
      AddAddresscontroller(),
    );
  }
}
