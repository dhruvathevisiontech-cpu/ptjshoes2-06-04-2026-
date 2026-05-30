import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/onboarding/controller/onboardingcontroller.dart';
class Onboardingbinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Onboardingcontroller>(
      Onboardingcontroller(),
    );
  }
}
