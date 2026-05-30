import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/splash/controller/splashcontroller.dart';
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(
      SplashController(),
    );
  }
}
