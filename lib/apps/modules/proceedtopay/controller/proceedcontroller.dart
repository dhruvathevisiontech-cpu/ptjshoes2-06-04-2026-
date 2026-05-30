import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Proceedcontroller extends GetxController {
  var address;
  var cartItems = [].obs;
  var cartId = "".obs;
  var isLoading = false.obs;

  final String url =
      "https://flutter-developer.myshopify.com/api/2024-01/graphql.json";

  final String token = "be51fad8bce68627b749e7c51bcab5d3";
  Future<void> removeFromCart(String lineId) async {
    if (cartId.value.isEmpty) return;

    // 🔥 optimistic UI
    cartItems.removeWhere((item) => item["id"] == lineId);

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "X-Shopify-Storefront-Access-Token": token,
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "query": """
mutation {
  cartLinesRemove(
    cartId: "${cartId.value}",
    lineIds: ["$lineId"]
  ) {
    cart { id }
  }
}
"""
      }),
    );

    // 🔥 optional safety refresh
    await fetchCart();
  }
  Future<void> fetchCart() async {
    if (cartId.value.isEmpty) return;

    isLoading(true);

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "X-Shopify-Storefront-Access-Token": token,
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "query": """
query {
  cart(id: "${cartId.value}") {
    lines(first: 20) {
      edges {
        node {
          id
          quantity
          merchandise {
            ... on ProductVariant {
              title
              image { url }
              price { amount }
              product { title }
            }
          }
        }
      }
    }
  }
}
"""
      }),
    );

    var data = json.decode(response.body);

    // 🔥 HANDLE INVALID CART
    if (data['data']['cart'] == null) {
      clearCart();
      isLoading(false);
      return;
    }

    var lines = data['data']['cart']['lines']['edges'];

    cartItems.value = lines.map((e) {
      var node = e['node'];
      var merch = node['merchandise'];

      return {
        "id": node['id'],
        "title": merch['product']['title'],
        "variant": merch['title'],
        "image": merch['image']?['url'],
        "price": merch['price']['amount'],
        "quantity": node['quantity'],
      };
    }).toList();

    isLoading(false);
  }
  Future<void> updateCartQuantity(String lineId, int qty) async {
    if (cartId.value.isEmpty) return;

    if (qty < 1) {
      await removeFromCart(lineId); // 🔥 auto delete
      return;
    }
    int index = cartItems.indexWhere((e) => e["id"] == lineId);
    if (index != -1) {
      cartItems[index]["quantity"] = qty;
      cartItems.refresh(); // 🔥 IMPORTANT
    }
    await http.post(
      Uri.parse(url),
      headers: {
        "X-Shopify-Storefront-Access-Token": token,
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "query": """
mutation updateCart(\$cartId: ID!, \$lineId: ID!, \$qty: Int!) {
  cartLinesUpdate(
    cartId: \$cartId,
    lines: [
      {
        id: \$lineId
        quantity: \$qty
      }
    ]
  ) {
    cart { id }
  }
}
""",
        "variables": {
          "cartId": cartId.value,
          "lineId": lineId,
          "qty": qty
        }
      }),
    );

    await fetchCart();
  }
  void clearCart() {
    cartId.value = "";
    cartItems.clear();
    // box.remove("cartId");
  }
  @override
  void onInit() {
    super.onInit();
    address = Get.arguments['address'];
    cartItems.value = List.from(Get.arguments['cart']);
    cartId.value = Get.arguments['cartId']; // ✅ IMPORTANT
  }
  String get formattedTotalPrice {
    return getTotalPrice().toStringAsFixed(2);
  }
  double getTotalPrice() {
    double total = 0;

    for (var item in cartItems) {
      double price = double.tryParse(item["price"].toString()) ?? 0;
      int qty = item["quantity"] ?? 1;

      total += price * qty;
    }

    return total;
  }
}