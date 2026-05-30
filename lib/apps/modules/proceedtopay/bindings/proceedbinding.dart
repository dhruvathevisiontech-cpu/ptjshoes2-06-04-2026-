import 'package:get/get.dart';
import '../controller/proceedcontroller.dart';
class Proceedbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Proceedcontroller>(
      Proceedcontroller(),
    );
  }
}
