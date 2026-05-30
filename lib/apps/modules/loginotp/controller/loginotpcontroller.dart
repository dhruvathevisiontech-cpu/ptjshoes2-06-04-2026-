import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/login/controller/logincontroller.dart';

class Loginotpcontroller extends GetxController {
  final List<TextEditingController> otpControllers =
  List.generate(6, (_) => TextEditingController());

  var isLoading = false.obs;
  var seconds = 30.obs;
  var canResend = false.obs;

  String getOTP() {
    return otpControllers.map((e) => e.text).join();
  }

  void startTimer() {
    seconds.value = 30;
    canResend.value = false;

    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 1));
      seconds.value--;

      if (seconds.value <= 0) {
        canResend.value = true;
        return false;
      }
      return true;
    });
  }

  void resendOTP() {
    if (!canResend.value) return;

    final loginController = Get.find<Logincontroller>();

    final email = loginController.inputController.text.trim();

    loginController.resendOTP(email);

    startTimer();
  }

  void verify() async {
    final otp = getOTP();

    if (otp.length < 6) {
      Get.snackbar("Error", "Enter complete OTP");
      return;
    }

    isLoading.value = true;

    final loginController = Get.find<Logincontroller>();
    await loginController.verifyOTP(otp);

    isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

}
