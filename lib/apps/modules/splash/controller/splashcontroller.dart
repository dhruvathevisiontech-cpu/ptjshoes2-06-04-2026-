import 'package:get/get.dart';
import 'package:ptjarena/apps/routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 3), () {
      Get.toNamed(Routes.PRODUCTLIST);
      // Get.offAllNamed(Routes.ONBOARDING);
    });
  }
}
