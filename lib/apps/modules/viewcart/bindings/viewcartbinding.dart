import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/viewcart/controller/viewcartcontroller.dart';
class Viewcartbinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Viewcartcontroller>(
          () => Viewcartcontroller(),
      fenix: true,
    );
  }
}
