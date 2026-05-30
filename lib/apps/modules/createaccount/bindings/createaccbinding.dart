import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/createaccount/controller/createacccontroller.dart';

class CreateAccbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CreateAcccontroller>(
      CreateAcccontroller(),
    );
  }
}
