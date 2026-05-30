import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../model/addressmodel.dart';
import '../../../routes/app_pages.dart';

class Editaddresscontroller extends GetxController {
  final formKey = GlobalKey<FormState>();

  final String shopDomain = "";
  final String accessToken = "";
  final int customerId = 9274511327488;

// Controllers
  TextEditingController homeController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController nearAreaController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController zipController = TextEditingController();
  TextEditingController countryController = TextEditingController();

  var selectedCountry = "".obs;
  var isLoading = false.obs;

  int? addressId;
  var isEditMode = false;

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null) {
      final data = Get.arguments as AddressModel;
      isEditMode = true;
      addressId = data.id;

      homeController.text = data.address1; // ✅ correct
      // 🔥 SPLIT address2 into street + near area
      if (data.address2 != null && data.address2.contains(',')) {
        final parts = data.address2.split(',');

        streetController.text = parts[0].trim();

        // join बाकी in case multiple commas
        nearAreaController.text = parts.sublist(1).join(',').trim();
      } else {
        // fallback if no comma
        streetController.text = data.address2 ?? "";
        nearAreaController.text = "";
      }
      cityController.text = data.city;
      stateController.text = data.state;
      zipController.text = data.zip;

      selectedCountry.value = data.country;
      countryController.text = data.country;
    }
  }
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

  Future<Map<String, String>> getCustomerName() async {
    final url = Uri.parse(
      "https://$shopDomain/admin/api/2024-01/customers/$customerId.json",
    );

    final response = await http.get(
      url,
      headers: {
        "X-Shopify-Access-Token": accessToken,
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return {
        "first_name": data["customer"]["first_name"] ?? "",
        "last_name": data["customer"]["last_name"] ?? "",
      };
    } else {
      return {"first_name": "", "last_name": ""};
    }
  }
// 🚀 UPDATE API
  Future<void> updateAddress() async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        "https://$shopDomain/admin/api/2024-01/customers/$customerId/addresses/$addressId.json",
      );
      final name = await getCustomerName();

      final body = {
        "address": {
          "first_name": name["first_name"],
          "last_name": name["last_name"],
          "address1": homeController.text,
          "address2": "${streetController.text}, ${nearAreaController.text}",
          "city": cityController.text,
          "province": stateController.text,
          "country": selectedCountry.value,
          "zip": zipController.text,
        }
      };
      final response = await http.put(
        url,
        headers: {
          "X-Shopify-Access-Token": accessToken,
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        log("Response: ${response.body}");
        Get.snackbar("Success", "Address Updated ✅");
        Get.offNamed(Routes.ADD_ADDRESS);
      } else {
        Get.snackbar("Error", "Failed: ${response.statusCode}");
      }

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      updateAddress();
    }
  }

}