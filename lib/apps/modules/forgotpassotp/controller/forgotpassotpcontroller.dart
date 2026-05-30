import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Forgotpassotpcontroller extends GetxController {
  final List<TextEditingController> otpControllers1 =
  List.generate(6, (_) => TextEditingController());

  var isLoading = false.obs;
  var seconds = 30.obs;
  var canResend = false.obs;

  String getOTP() {
    return otpControllers1.map((e) => e.text).join();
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


  @override
  void onInit() {
    super.onInit();
    startTimer();
  }
}