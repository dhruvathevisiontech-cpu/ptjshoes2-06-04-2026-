import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/routes/app_pages.dart';
import 'package:http/http.dart' as http;

class Logincontroller extends GetxController {
  final formKey = GlobalKey<FormState>();
  static const String storefrontToken = "c71631f99e3257f1f6749095e0682220";
  static const String baseUrl = "https://flutter-developer.myshopify.com/api/2024-01/graphql.json";
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var emailError = "".obs;
  var isEmailValid = false.obs;
  var isSubmitted = false.obs;
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    if (!GetUtils.isEmail(value)) {
      return "Enter valid email";
    }
    return null;
  }
  void validateEmailLive(String value) {
    if (value.isEmpty) {
      if (isSubmitted.value) {
        emailError.value = "Email is required";
      } else {
        emailError.value = "";
      }
      isEmailValid.value = false;
    } else if (!GetUtils.isEmail(value)) {
      emailError.value = "Please enter valid email address";
      isEmailValid.value = false;
    } else {
      emailError.value = "";
      isEmailValid.value = true;
    }
  }
  final inputController = TextEditingController();
  int retryCount = 0;
  var inputError = "".obs;
  var isInputValid = false.obs;
  var isPhoneInput = false.obs;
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
  var selectedCountryCode = "+1".obs;
  var selectedCountryCodeCode = "US".obs;
  void detectInputType(String value) {
    if (RegExp(r'^[0-9]*$').hasMatch(value) && value.isNotEmpty) {
      isPhoneInput.value = true;
    } else {
      isPhoneInput.value = false;
    }
  }
  var passwordError = "".obs;
  var isPasswordValid = false.obs;
  void validatePasswordLive(String value) {
    if (value.isEmpty) {
      if (isSubmitted.value) {
        passwordError.value = "Password is required";
      } else {
        passwordError.value = "";
      }
      isPasswordValid.value = false;
      return;
    }

    if (value.length < 8) {
      passwordError.value = "Minimum 8 characters required";
      isPasswordValid.value = false;
      return;
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      passwordError.value = "At least 1 uppercase letter required";
      isPasswordValid.value = false;
      return;
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      passwordError.value = "At least 1 lowercase letter required";
      isPasswordValid.value = false;
      return;
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      passwordError.value = "At least 1 number required";
      isPasswordValid.value = false;
      return;
    }

    if (!RegExp(r'[@$!%*?&]').hasMatch(value)) {
      passwordError.value = "At least 1 special character required";
      isPasswordValid.value = false;
      return;
    }

    passwordError.value = "";
    isPasswordValid.value = true;
  }
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    final regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
    );
    if (!regex.hasMatch(value)) {
      return "Min 8 Char, Incl.1 uppercase and 1 lowercase letter, 1 number and 1 special charcter";
    }

    return null;
  }

  var isLoading = false.obs;
  var isSuccess = false.obs;
  String generateOTP() {
    return (100000 + Random().nextInt(900000)).toString();
  }
  Future<void> saveOTP(String email, String otp) async {
    await FirebaseFirestore.instance
        .collection("otp")
        .doc(email)
        .set({
      "otp": otp,
      "expires": DateTime.now()
          .add(Duration(minutes: 5))
          .toIso8601String(),
    });
  }

  Future<void> login() async {
    isSubmitted.value = true;

    if (!formKey.currentState!.validate()) return;

    final input = inputController.text.trim();

    final email = GetUtils.isEmail(input)
        ? input
        : "$input@test.com";

    try {
      isLoading.value = true;
      bool userExists = await checkUserExists(email);

      if (!userExists) {
        Get.snackbar("Error", "User not registered");
        return;
      }
      String otp = generateOTP();

      await saveOTP(email, otp);
      Get.snackbar(
        "OTP Generated",
        "Your OTP is $otp",
        snackPosition: SnackPosition.TOP,
      );
      Get.toNamed(Routes.LOGINOTP);

    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> createShopifyCustomer(String email) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          "Content-Type": "application/json",
          "X-Shopify-Storefront-Access-Token": storefrontToken,
        },
        body: jsonEncode({
          "query": """
        mutation {
          customerCreate(input: {
            email: "$email",
            password: "Abc@123456"
          }) {
            customer {
              id
            }
            customerUserErrors {
              message
            }
          }
        }
        """
        }),
      );

      final data = jsonDecode(response.body);
      if (data['errors'] != null) {
        Get.snackbar("Error", data['errors'][0]['message']);
        return;
      }

      final customerCreate = data['data']?['customerCreate'];
      final customer = customerCreate?['customer'];
      final errors = customerCreate?['customerUserErrors'];

      if (customer != null) {
      } else if (errors != null && errors.isNotEmpty) {
        final message = errors[0]['message'];

        if (message.contains("taken")) {
          print("User already exists in Shopify");
        } else {
          print("Shopify Error: $message");
        }
      } else {
        print("Unknown Shopify response");
      }

    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> verifyOTP(String enteredOtp) async {
    final input = inputController.text.trim();

    if (!GetUtils.isEmail(input)) {
      Get.snackbar("Error", "Enter valid email");
      return;
    }

    final email = input;

    try {
      isLoading.value = true;
      final doc = await FirebaseFirestore.instance
          .collection("otp")
          .doc(email)
          .get();

      if (!doc.exists) {
        Get.snackbar("Error", "OTP expired");
        return;
      }

      final data = doc.data();
      final savedOtp = data?['otp'];
      final expiry = DateTime.parse(data?['expires']);
      if (DateTime.now().isAfter(expiry)) {
        Get.snackbar("Error", "OTP expired");
        return;
      }
      if (savedOtp != enteredOtp) {
        Get.snackbar("Error", "Invalid OTP");
        return;
      }
      await FirebaseFirestore.instance
          .collection("otp")
          .doc(email)
          .delete();
      final userDoc = await FirebaseFirestore.instance
          .collection("users")
          .doc(email)
          .get();

      if (userDoc.exists) {
        Get.snackbar("Success", "Login successful");

        Get.offAllNamed(Routes.PRODUCTLIST);
      } else {
        Get.snackbar("Error", "User not registered");
        Get.offAllNamed(Routes.LOGIN);
      }

    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
  Future<bool> checkUserExists(String email) async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(email)
        .get();

    return doc.exists;
  }
  var isPasswordHidden = true.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
  var isClicked = false.obs;
  void setClicked(bool value) {
    isClicked.value = value;
  }
  Timer? _debounce;

  void onInputChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 300), () {
      detectInputType(value);
      validateEmailOrMobile(value);
    });
  }
  Future<void> resendOTP(String email) async {
    String otp = generateOTP();

    await saveOTP(email, otp);

    Get.snackbar(
      "OTP Resent",
      "New OTP is $otp",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    inputController.dispose();
    super.onClose();
  }
}
