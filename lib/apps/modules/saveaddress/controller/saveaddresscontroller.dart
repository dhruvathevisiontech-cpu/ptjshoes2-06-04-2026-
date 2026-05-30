import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../routes/app_pages.dart';

class Saveaddresscontroller extends GetxController {
  final formKey = GlobalKey<FormState>();
  final String shopDomain = "";
  final String accessToken = "";
  final int customerId = 9274511327488;
  TextEditingController homeController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController nearAreaController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController zipController = TextEditingController();

  // Validation
  String? validateHome(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter home/office/flat name";
    }
    if (value.length < 3) {
      return "Minimum 3 characters required";
    }
    return null;
  }
  String? validateStreet(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter street name";
    }

    if (value.length < 3) {
      return "Street name too short";
    }

    return null;
  }
  String? validateNearArea(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter nearby area / landmark";
    }

    if (value.length < 3) {
      return "Area name too short";
    }

    return null;
  }
  String? validateCity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter city";
    }

    if (value.length < 2) {
      return "City name too short";
    }

    // Optional: only letters (no numbers)
    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
      return "Enter valid city name";
    }

    return null;
  }
  String? validateState(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter state";
    }

    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
      return "Enter valid state name";
    }

    return null;
  }
  String? validateCountry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter country";
    }

    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
      return "Enter valid country name";
    }

    return null;
  }
  String? validateZip(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter ZIP code";
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return "Only numbers allowed";
    }

    if (value.length < 5) {
      return "Invalid ZIP code";
    }

    return null;
  }
  void submitForm() {
    if (formKey.currentState!.validate()) {
      addAddress(); // 🔥 CALL API
      Get.snackbar("Success", "Validation Passed ✅");
    } else {
      Get.snackbar("Error", "Please fix errors ❌");
    }
  }
  var selectedCountry = "".obs;
  Future<void> addAddress() async {
    try {
      // isLoading.value = true;
      final url = Uri.parse(
        "https://$shopDomain/admin/api/2024-01/customers/$customerId/addresses.json",
      );

      final body = {
        "address": {
          "first_name": homeController.text,
          "address1": streetController.text,
          "address2": nearAreaController.text,
          "city": cityController.text,
          "province": stateController.text,
          "country_code": selectedCountry.value,
          "zip": zipController.text,
        }
      };

      final response = await http.post(
        url,
        headers: {
          "X-Shopify-Access-Token": accessToken,
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 201) {
        Get.snackbar("Success", "Address Added ✅");

        // 🔥 Refresh address list
        // call your fetchAddresses() if needed

        Get.offNamed(Routes.ADD_ADDRESS);
      } else {
        Get.snackbar("Error", "Failed: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      // isLoading.value = false;
    }
  }
  @override
  void onClose() {
    homeController.dispose();
    super.onClose();
  }
}