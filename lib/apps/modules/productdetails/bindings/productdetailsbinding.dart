import 'package:get/get.dart';
import '../controller/productdetailscontroller.dart';

class Productdetailsbinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Productdetailscontroller>(
          () => Productdetailscontroller(),
    );
  }
}
