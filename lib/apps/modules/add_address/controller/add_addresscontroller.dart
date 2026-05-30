import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../model/addressmodel.dart';

class AddAddresscontroller extends GetxController {
  var selectedIndex = 0.obs;
  var isLoading = false.obs;
  var addresses = <AddressModel>[].obs;

  final String shopDomain = "";
  final String accessToken = "";
  final int customerId = 9274511327488; // replace
  var cartItems = [];
  var cartId = "";      // ✅ ADD THIS (important)


  @override
  void onInit() {
    super.onInit();
    fetchAddresses();
    if (Get.arguments != null) {
      cartItems = Get.arguments['cart'];
      cartId = Get.arguments['cartId'];
    }
  }

  void selectAddress(int index) {
    print("Selected index: $index");
    selectedIndex.value = index;
  }

  Future<void> fetchAddresses() async {
    try {
      isLoading.value = true;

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
        final customer = data["customer"];
        final List addressList = customer["addresses"];
        print(response.statusCode);
        print(response.body);
        addresses.value = addressList.map((addr) {
          return AddressModel(
            id: addr["id"] ?? 0,
            firstName: addr["first_name"] ?? "",
            address1: addr["address1"] ?? "",
            address2: addr["address2"] ?? "",
            city: addr["city"] ?? "",
            state: addr["province"] ?? "",
            country: addr["country"] ?? "",
            countryCode: addr["country_code"] ?? "", // 🔥 IMPORTANT
            zip: addr["zip"] ?? "",
            phone: addr["phone"] ?? "",
          );
        }).toList();
      } else {
        Get.snackbar("Error", "Failed: ${response.statusCode}");
        log("Error ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
      log("Error ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> deleteAddress(int id) async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        "https://$shopDomain/admin/api/2024-01/customers/$customerId/addresses/$id.json",
      );

      final response = await http.delete(
        url,
        headers: {
          "X-Shopify-Access-Token": accessToken,
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Address deleted 🗑️");

        fetchAddresses(); // 🔥 refresh list
      } else {
        Get.snackbar("Error", "Delete failed: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}