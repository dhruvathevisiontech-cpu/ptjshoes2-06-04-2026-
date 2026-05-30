import 'package:get/get.dart';

class Createaccotpcontroller extends GetxController {
  late String value;
  var isPhone = false.obs;
  late String countryCode;
  late String countryFlag;

  @override
  void onInit() {
    super.onInit();
    final data = Get.arguments ?? {};
    value = data["value"] ?? "";
    isPhone.value = data["isPhone"] ?? false;
    countryCode = data["countryCode"] ?? "+91";
    countryFlag = data["countryFlag"] ?? "IN";
  }
  String get otpMessage {
    if (isPhone.value) {
      return "We have sent you an SMS with a code to number $countryCode $value";
    } else {
      return "We have sent you an email with a code to $value";
    }
  }
}