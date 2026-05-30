import 'package:get/get.dart';
import '../controller/productlistcontroller.dart';
class Productlistbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Productlistcontroller>(
      Productlistcontroller(),
      permanent: true
    );
  }
}
