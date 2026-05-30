import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class Forgotpasscontroller extends GetxController {
  final inputController = TextEditingController();
  Timer? _debounce;
  var inputError = "".obs;
  var isInputValid = false.obs;
  var isPhoneInput = false.obs;
  var selectedCountryCode = "+1".obs;
  var selectedCountryCodeCode = "US".obs;

  void onInputChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 300), () {
      detectInputType(value);
      validateEmailOrMobile(value);
    });
  }
  String? validateEmailOrMobileField(String? value) {
    if (value == null || value.isEmpty) {
      return "Email or mobile number is required";
    }

    bool isEmail = GetUtils.isEmail(value);
    bool isPhone = RegExp(r'^[0-9]{10}$').hasMatch(value);

    if (!isEmail && !isPhone) {
      return "Enter valid email or 10-digit mobile number";
    }

    return null;
  }
  void validateEmailOrMobile(String value) {
    if (value.isEmpty) {
      inputError.value = "";
      isInputValid.value = false;
      return;
    }

    bool isEmail = GetUtils.isEmail(value);
    bool isPhone = RegExp(r'^[0-9]{10}$').hasMatch(value);

    if (!isEmail && !isPhone) {
      inputError.value = "Enter valid email or 10-digit mobile number";
      isInputValid.value = false;
      return;
    }

    inputError.value = "";
    isInputValid.value = true;
  }
  void detectInputType(String value) {
    if (RegExp(r'^[0-9]*$').hasMatch(value) && value.isNotEmpty) {
      isPhoneInput.value = true;
    } else {
      isPhoneInput.value = false;
    }
  }
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> sendCode() async {
    final input = inputController.text.trim();

    if (!isInputValid.value) {
      Get.snackbar("Error", "Enter valid email or mobile number");
      return;
    }
    try {
      if (GetUtils.isEmail(input)) {
        await _auth.sendPasswordResetEmail(email: input);
        Get.snackbar(
          "Email Sent",
          "Password reset link sent to your email",
        );
      }
      else {
        String phone = "${selectedCountryCode.value}$input";

        await _auth.verifyPhoneNumber(
          phoneNumber: phone,

          verificationCompleted: (PhoneAuthCredential credential) async {
            await _auth.signInWithCredential(credential);
          },

          verificationFailed: (FirebaseAuthException e) {
            Get.snackbar("Error", e.message ?? "Verification failed");
          },
          codeSent: (String verificationId, int? resendToken) {
            Get.snackbar("OTP Sent", "Check your phone");
            Get.toNamed(Routes.FORGOTPASSOTP, arguments: {
              "verificationId": verificationId,
              "phone": phone
            });
          },

          codeAutoRetrievalTimeout: (String verificationId) {},
        );
      }

    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}