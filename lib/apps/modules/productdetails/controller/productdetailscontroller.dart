import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../viewcart/controller/viewcartcontroller.dart';

class Productdetailscontroller extends GetxController {
  var isLoading = true.obs;
  var product = {}.obs;
  var currentIndex = 0.obs;
  PageController pageController = PageController(initialPage: 0);
  var selectedColor = "".obs;
  var selectedVariant = {}.obs;
  var colors = <String>[].obs;
  void selectVariant() {
    var match = variants.firstWhere(
          (v) {
        var options = v["options"] ?? [];

        String? color = options
            .firstWhere((o) => o['name'] == "Color", orElse: () => {})['value'];

        String? size = options
            .firstWhere((o) => o['name'] == "Size", orElse: () => {})['value'];

        return color == selectedColor.value &&
            size == selectedSize.value;
      },
      orElse: () => {},
    );

// 🔥 fallback if exact match not found
    if (match.isEmpty) {
      match = variants.firstWhere(
            (v) => v["color"] == selectedColor.value,
        orElse: () => {},
      );
    }

    if (match.isEmpty || match["id"] == null) {
      selectedVariant.value = {};
      return;
    }

    selectedVariant.value = match;

    int index = match["imageIndex"] ?? 0;
    if (index < 0 || index >= (product["images"] ?? []).length) {
      index = 0;
    }

    currentIndex.value = index;

    pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
  late Viewcartcontroller cartController;


  @override
  void onInit() {
    super.onInit();

    // ✅ SAFE INIT
    cartController = Get.put(Viewcartcontroller(), permanent: true);
    // your existing code
    final handle = Get.arguments['handle'];
    if (handle != null) {
      fetchProductDetail(handle);
    }
  }
  Future<void> addToCart() async {
    if (selectedVariant.isEmpty || selectedVariant["id"] == null) {
      Get.snackbar("Error", "Please select variant");
      return;
    }

    String variantId = selectedVariant["id"];

    try {
      isLoading(true);

      // 🔥 Add multiple quantity (loop or update)
      await cartController.addToCart(
        variantId,
        quantity.value, // ✅ only once
      );

      Get.snackbar("Success", "Added to cart");

    } catch (e) {
      Get.snackbar("Error", e.toString());
      log("Error: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }
  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
  var variants = [].obs;
  var sizes = <String>[].obs;
  var selectedSize = "".obs;
  String? typeOfCleat;
  String? shoeMaterial;
  String? lacing;
  String? insoleRemovable;
  var reviews = [].obs;
  var reviewLoading = false.obs;
  String getProductId(String gid) {
    return gid.split('/').last;
  }

  Future<void> fetchReviews(String productId,String handle) async {
    try {
      reviewLoading(true);

      final response = await http.get(
        Uri.parse(
            "https://judge.me/api/v1/reviews"
                "?api_token=zuV0nDD2hCR5-OkQE8kJMUKpoI0"
                "&shop_domain=flutter-developer.myshopify.com"
                "&per_page=50"
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        List allReviews = data['reviews'] ?? [];
        reviews.value = allReviews.where((r) {
          return r['product_handle'] == handle;
        }).toList();
        if (reviews.isNotEmpty) {
          double total = 0;

          for (var r in reviews) {
            total += (r['rating'] ?? 0);
          }

          double avg = total / reviews.length;

          product["avgRating"] = avg.toStringAsFixed(1);
          product["reviewCount"] = reviews.length.toString();
        } else {
          product["avgRating"] = "0";
          product["reviewCount"] = "0";
        }
      } else {
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      reviewLoading(false);
    }
  }
  Future<List<String>> fetchAllImages(String handle) async {
    List<String> allImages = [];
    String? cursor;
    bool hasNextPage = true;

    while (hasNextPage) {
      final response = await http.post(
        Uri.parse('https://flutter-developer.myshopify.com/api/2024-01/graphql.json'),
        headers: {
          "X-Shopify-Storefront-Access-Token": "be51fad8bce68627b749e7c51bcab5d3",
          "Content-Type": "application/json"
        },
        body: jsonEncode({
          "query": """
query getProduct(\$handle: String!, \$cursor: String) {
  product(handle: \$handle) {
    images(first: 10, after: \$cursor) {
      edges {
        cursor
        node { url }
      }
      pageInfo {
        hasNextPage
      }
    }
  }
}
""",
          "variables": {
            "handle": handle,
            "cursor": cursor
          }
        }),
      );

      var data = jsonDecode(response.body);
      var imagesData = data['data']['product']['images'];

      List edges = imagesData['edges'];

      for (var e in edges) {
        allImages.add(e['node']['url']);
      }

      hasNextPage = imagesData['pageInfo']['hasNextPage'];

      if (hasNextPage) {
        cursor = edges.last['cursor']; // move to next page
      }
    }

    return allImages;
  }
  void fetchProductDetail(String handle) async {
    try {
      isLoading(true);
      final imagesFuture = fetchAllImages(handle);
      final response = await http.post(
        Uri.parse(
            'https://flutter-developer.myshopify.com/api/2024-01/graphql.json'),
        headers: {
          "X-Shopify-Storefront-Access-Token":
          "be51fad8bce68627b749e7c51bcab5d3",
          "Content-Type": "application/json"
        },
        body: jsonEncode({
          "query": """
query getProduct(\$handle: String!) {
  product(handle: \$handle) {
    id
    title
    description

    variants(first: 50) {
  edges {
    node {
      id
      availableForSale
      quantityAvailable
      price { amount }
      compareAtPrice { amount }
      image { url }
      selectedOptions {
        name
        value
      }
    }
  }
}

  metafields(identifiers: [
  { namespace: "custom", key: "product_material" },
  { namespace: "custom", key: "size_chart" },

  { namespace: "custom", key: "type_of_cleat" },
  { namespace: "custom", key: "shoe_material" },
  { namespace: "custom", key: "lacing" },
  { namespace: "custom", key: "insole_removable" },
]) {
  key
  value
}
  }
}
""",
          "variables": {"handle": handle}
        }),
      );
      var imagesList = await imagesFuture;
      // ✅ Ensure all variant images exist in images list

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['data'] == null) {
          product.value = {};
          return;
        }
        for (var edge in data['data']['product']['variants']['edges']) {
          String? variantImg = edge['node']['image']?['url'];

          if (variantImg != null && !imagesList.contains(variantImg)) {
            imagesList.add(variantImg); // ✅ CORRECT
          }
        }
        var node = data['data']['product'];
        var productId = getProductId(node['id']);
        fetchReviews(productId, handle);
        if (node == null) {
          product.value = {};
          return;
        }
        String? material;
        String? sizeChart;
        var metafields = node['metafields'];
        if (metafields != null && metafields is List) {
          for (var m in metafields) {
            if (m == null) continue;

            switch (m['key']) {
              case 'product_material':
                try {
                  final decoded = jsonDecode(m['value']);

                  String extractedText = "";

                  void parseNode(node) {
                    if (node == null) return;

                    if (node is Map) {
                      if (node['type'] == 'text') {
                        extractedText += node['value'] ?? '';
                      }

                      if (node['type'] == 'paragraph') {
                        extractedText += "\n"; // ✅ FIXED
                      }

                      if (node['children'] != null) {
                        for (var child in node['children']) {
                          parseNode(child);
                        }
                      }
                    }
                  }

                  parseNode(decoded);

                  material = extractedText
                      .replaceAll(RegExp(r'\n\s*\n'), '\n') // ✅ remove extra gaps
                      .trim();

                } catch (e) {
                  material = "";
                  Get.snackbar("Error", e.toString());
                }
                break;

              case 'type_of_cleat':
                typeOfCleat = m['value'];
                break;

              case 'shoe_material':
                shoeMaterial = m['value'];
                break;

              case 'lacing':
                lacing = m['value'];
                break;

              case 'insole_removable':
                insoleRemovable = m['value'];
                break;

              case 'size_chart':
                product["sizeChart"] = m['value'];
                break;
            }
          }
        }
        String? sizeChartUrl;
        /// ✅ SET PRODUCT (ONLY ONCE)

        for (var img in imagesList) {
          if (img.toLowerCase().contains("size") ||
              img.toLowerCase().contains("guide")) {
            sizeChartUrl = img;
            break;
          }
        }
        product.value = {
          "title": node['title'],
          "description": node['description'],
          "images": imagesList,
          "price": node['variants']['edges'][0]['node']['price']['amount'],
          "originalPrice":
          node['variants']['edges'][0]['node']['compareAtPrice']?['amount'],

          "material": material,
          "sizeChart": sizeChart,

          // ✅ NEW FIELDS
          "typeOfCleat": typeOfCleat,
          "shoeMaterial": shoeMaterial,
          "lacing": lacing,
          "insoleRemovable": insoleRemovable,
        };
        variants.value = node['variants']['edges'].map((e) {
          var v = e['node'];
          String? imageUrl = v['image']?['url'];
          int imageIndex = imagesList.indexWhere((img) => img == imageUrl);
          if (imageIndex == -1 && imageUrl != null) {
            imagesList.add(imageUrl);
            imageIndex = imagesList.length - 1;
          }
          return {
            "id": v['id'],
            "price": v['price']['amount'],
            "compareAtPrice": v['compareAtPrice']?['amount'],
            "image": imageUrl,
            "imageIndex": imageIndex, // ✅ IMPORTANT
            "available": v['availableForSale'] ?? false,
            "qty": v['quantityAvailable'] ?? 0,
            "color": v['selectedOptions'] != null
                ? v['selectedOptions']
                .firstWhere((o) => o['name'] == "Color", orElse: () => {})['value']
                : null,
            "options": v['selectedOptions'],
          };
        }).toList();

        if (variants.isNotEmpty) {
          selectedVariant.value = variants.first;

          var options = variants.first["options"];

          selectedColor.value = options
              ?.firstWhere((o) => o['name'] == "Color", orElse: () => {})['value'] ??
              "";

          selectedSize.value = options
              ?.firstWhere((o) => o['name'] == "Size", orElse: () => {})['value'] ??
              "";
        }
        sizes.value = variants
            .map((v) {
          var options = v["options"]; // we'll add this below
          if (options == null) return null;

          var sizeOption = options.firstWhere(
                (o) => o['name'] == "Size",
            orElse: () => {},
          );

          return sizeOption['value'];
        })
            .where((s) => s != null && s != "")
            .toSet()
            .toList()
            .cast<String>();
        /// ✅ SET COLORS
        colors.value = variants
            .map((v) => v["color"])
            .where((c) => c != null && c != "")
            .toSet()
            .toList()
            .cast<String>();
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
  String extractedText = "";
  bool get isSelectedVariantAvailable {
    return selectedVariant["available"] == true;
  }
  void parseNode(node) {
    if (node == null) return;

    if (node is Map) {
      if (node['type'] == 'text') {
        extractedText += node['value'] ?? '';
      }
      if (node['type'] == 'paragraph') {
        extractedText += "\n\n";
      }
      if (node['bold'] == true) {
        extractedText += "**";
      }
      if (node['children'] != null) {
        for (var child in node['children']) {
          parseNode(child);
        }
      }
      if (node['bold'] == true) {
        extractedText += "**";
      }
    }
  }
  var isExpanded = false.obs;

  void toggleDescription() {
    isExpanded.value = !isExpanded.value;
  }
  var isExpanded1 = false.obs;

  void toggleDescription1() {
    isExpanded1.value = !isExpanded1.value;
  }
  var quantity = 1.obs;

  void incrementQty() {
    quantity.value++;
  }

  void decrementQty() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
  String timeAgo(String dateString) {
    DateTime date = DateTime.parse(dateString);
    Duration diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} hr ago";
    if (diff.inDays < 7) return "${diff.inDays} days ago";
    if (diff.inDays < 30) return "${(diff.inDays / 7).floor()} weeks ago";
    if (diff.inDays < 365) return "${(diff.inDays / 30).floor()} months ago";

    return "${(diff.inDays / 365).floor()} years ago";
  }
  double get avgRating {
    if (reviews.isEmpty) return 0;
    double total = 0;
    for (var r in reviews) {
      total += (r['rating'] ?? 0);
    }
    return total / reviews.length;
  }

  Map<int, int> get ratingBreakdown {
    Map<int, int> map = {5:0,4:0,3:0,2:0,1:0};

    for (var r in reviews) {
      int rating = r['rating'] ?? 0;
      if (map.containsKey(rating)) {
        map[rating] = map[rating]! + 1;
      }
    }
    return map;
  }
}
