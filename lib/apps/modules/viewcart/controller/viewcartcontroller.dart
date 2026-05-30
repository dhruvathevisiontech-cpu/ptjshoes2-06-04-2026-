import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class Viewcartcontroller extends GetxController {
  var cartId = "".obs;
  var cartItems = [].obs;
  var isLoading = false.obs;
  final String url =
      "https://flutter-developer.myshopify.com/api/2024-01/graphql.json";

  final String token = "be51fad8bce68627b749e7c51bcab5d3";

  /// 🔥 CREATE CART
  Future<void> createCart(String variantId, int qty) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "X-Shopify-Storefront-Access-Token": token,
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "query": """
mutation cartCreate(\$variantId: ID!) {
  cartCreate(
    input: {
      lines: [
        {
          quantity: $qty
          merchandiseId: \$variantId
        }
      ]
    }
  ) {
    cart {
      id
      checkoutUrl
    }
  }
}
""",
        "variables": {
          "variantId": variantId
        }
      }),
    );

    var data = json.decode(response.body);

    print("FULL RESPONSE: $data");

    if (data['errors'] != null) {
      print("Shopify Error: ${data['errors']}");
      return;
    }

    var cart = data['data']?['cartCreate']?['cart'];

    if (cart == null) {
      print("Cart is null");
      return;
    }

    cartId.value = cart['id'];
    box.write("cartId", cartId.value);
    print("Checkout URL: ${cart['checkoutUrl']}");
  }
  Future<void> updateCartQuantity(String lineId, int qty) async {
    if (cartId.value.isEmpty) return;

    if (qty < 1) {
      await removeFromCart(lineId); // 🔥 auto delete
      return;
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
  Future<void> addToCart(String variantId, int qty) async {
    log("BEFORE ADD → CART ID: ${cartId.value}");

    if (cartId.value.isEmpty) {
      await createCart(variantId, qty);
    } else {
      await addLine(variantId, qty);
    }

    log("AFTER ADD → CART ID: ${cartId.value}");

    await fetchCart();
  }
  Future<void> addLine(String variantId, int qty) async {
    await http.post(
      Uri.parse(url),
      headers: {
        "X-Shopify-Storefront-Access-Token": token,
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "query": """
mutation addLine(\$cartId: ID!, \$variantId: ID!, \$qty: Int!) {
  cartLinesAdd(
    cartId: \$cartId,
    lines: [
      {
        quantity: \$qty
        merchandiseId: \$variantId
      }
    ]
  ) {
    cart { id }
  }
}
""",
        "variables": {
          "cartId": cartId.value,
          "variantId": variantId,
          "qty": qty
        }
      }),
    );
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
  double getTotalPrice() {
    double total = 0;

    for (var item in cartItems) {
      double price = double.tryParse(item["price"].toString()) ?? 0;
      int qty = item["quantity"] ?? 1;

      total += price * qty;
    }

    return total;
  }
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
  String get formattedTotalPrice {
    return getTotalPrice().toStringAsFixed(2);
  }
  void clearCart() {
    cartId.value = "";
    cartItems.clear();
    box.remove("cartId");
  }
  final box = GetStorage();
  @override
  void onInit() {
    super.onInit();
    cartId.value = box.read("cartId") ?? "";
    if (cartId.value.isNotEmpty) {
      fetchCart(); // 🔥 restore cart
    }
  }
}