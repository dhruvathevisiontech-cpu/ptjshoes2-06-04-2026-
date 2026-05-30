import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ptjarena/apps/routes/app_pages.dart';
import 'package:http/http.dart' as http;

class CreateAcccontroller extends GetxController {
  FocusNode focusNode = FocusNode();
  RxBool isFocused = false.obs;
  FocusNode focusNode1 = FocusNode();
  RxBool isFocused1 = false.obs;
  FocusNode focusNode2 = FocusNode();
  RxBool isFocused2 = false.obs;
  FocusNode focusNode3 = FocusNode();
  RxBool isFocused3 = false.obs;
  FocusNode focusNode4 = FocusNode();
  RxBool isFocused4 = false.obs;

  void toggleButton() {
    isClicked.value = !isClicked.value;
  }
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isClicked = false.obs;
  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
  String? validateLastName(String? value) {
    if (value == null || value.isEmpty) {
      return "Last Name is required";
    }
    return null;
  }

  String? validateBirthday(String? value) {
    if (value == null || value.isEmpty) {
      return "Birthday is required";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    if (!GetUtils.isEmail(value)) {
      return "Enter valid email";
    }
    return null;
  }

  Rx<File?> selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      selectedImage.value = File(image.path);
      update();
    }
  }
  Future<String?> uploadImageToCloudinary() async {
    if (selectedImage.value == null) return null;

    try {
      String cloudName = "dbrj1tm6h";
      String uploadPreset = "my_unsigned_preset";

      var uri = Uri.parse(
        "https:api.cloudinary.com/v1_1/$cloudName/image/upload",
      );

      var request = http.MultipartRequest("POST", uri);

      request.fields['upload_preset'] = uploadPreset;

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          selectedImage.value!.path,
        ),
      );

      var response = await request.send();
      var res = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        final data = jsonDecode(res.body);
        return data['secure_url'];
      } else {
        Get.snackbar("Upload failed", res.body);
        return null;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return null;
    }
  }
  Future<void> registerUser() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      String uid = userCredential.user!.uid;
      String? imageUrl = await uploadImageToCloudinary();
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        "firstName": firstNameController.text.trim(),
        "lastName": lastNameController.text.trim(),
        "email": emailController.text.trim(),
        "image": imageUrl ?? "",
        "createdAt": FieldValue.serverTimestamp(),
      });
      Get.snackbar("Success", "Account Created");
      Get.offAllNamed(Routes.ONBOARDING);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  var selectedOptions = <int>{}.obs;
  var firstNameError = "".obs;
  var isFirstNameValid = false.obs;

  void validateFirstNameLive(String value) {
    if (value.isEmpty) {
      firstNameError.value = "";
      isFirstNameValid.value = false;
      return;
    }

    if (value.length < 2) {
      firstNameError.value = "Minimum 2 characters required";
      isFirstNameValid.value = false;
      return;
    }
    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
      firstNameError.value = "Only alphabets allowed";
      isFirstNameValid.value = false;
      return;
    }
    firstNameError.value = "";
    isFirstNameValid.value = true;
  }
  String? validateFirstName(String? value) {
    if (value == null || value.isEmpty) {
      return "First name is required";
    }
    if (value.length < 2) {
      return "Minimum 2 characters required";
    }
    if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
      return "Only alphabets allowed";
    }
    return null;
  }

  var inputError = "".obs;
  var isInputValid = false.obs;
  final inputController = TextEditingController();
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
  var isPhoneInput = false.obs;
  var isSubmitted = false.obs;
  void detectInputType(String value) {
    if (RegExp(r'^[0-9]*$').hasMatch(value) && value.isNotEmpty) {
      isPhoneInput.value = true;
    } else {
      isPhoneInput.value = false;
    }
  }
  var selectedCountryCode = "+1".obs;
  var selectedCountryCodeCode = "US".obs;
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
  var isAgreed = false.obs;

  void toggleAgreement(bool value) {
    isAgreed.value = value;
  }
  var isSuccess = false.obs;

}
