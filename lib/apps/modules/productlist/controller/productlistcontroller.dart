import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Productlistcontroller extends GetxController {
  var products = [].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    print("Controller Init Called");
    fetchCollections();
    super.onInit();
  }

  var collections = [].obs;
  var hasNextPage = true;
  String? cursor;

  Future<void> fetchCollections() async {
    try {
      /// 🔥 ADD THIS FIRST
      collections.clear();
      cursor = null;
      hasNextPage = true;

      /// 🔥 ADD "ALL" ONLY ONCE
      collections.add({
        "title": "All",
        "handle": "all",
      });

      while (hasNextPage) {
        final response = await http.post(
          Uri.parse('https://flutter-developer.myshopify.com/api/2024-01/graphql.json'),
          headers: {
            "X-Shopify-Storefront-Access-Token":
            "be51fad8bce68627b749e7c51bcab5d3",
            "Content-Type": "application/json"
          },
          body: jsonEncode({
            "query": """
          query getCollections(\$cursor: String) {
            collections(first: 10, after: \$cursor) {
              edges {
                cursor
                node {
                  title
                  handle
                }
              }
              pageInfo {
                hasNextPage
              }
            }
          }
          """,
            "variables": {"cursor": cursor}
          }),
        );

        if (response.statusCode == 200) {
          var jsonData = json.decode(response.body);
          var collectionData = jsonData['data']['collections'];
          var edges = collectionData['edges'];

          collections.addAll(edges.map((e) {
            return {
              "title": e['node']['title'],
              "handle": e['node']['handle'],
            };
          }).where((c) => c['handle'] != 'all').toList());

          if (edges.isNotEmpty) {
            cursor = edges.last['cursor'];
          }

          hasNextPage = collectionData['pageInfo']['hasNextPage'];
        } else {
          break;
        }
      }

      /// 🔥 Load "All" products initially
      fetchProducts("all");

    } catch (e) {
      Get.snackbar("Exception", e.toString());
    }
  }
  void fetchProducts(String handle) async {
    try {
      isLoading(true);

      String query;

      if (handle == "all") {
        /// 🔥 FETCH ALL PRODUCTS
        query = """
      query {
        products(first: 20) {
          edges {
            node {
              title
              handle
              images(first: 1) {
                edges {
                  node {
                    url
                  }
                }
              }
              variants(first: 1) {
                edges {
                  node {
                    price {
                      amount
                    }
                    compareAtPrice {
                      amount
                    }
                  }
                }
              }
            }
          }
        }
      }
      """;
      } else {
        /// 🔥 FETCH COLLECTION PRODUCTS
        query = """
      query getCollection(\$handle: String!) {
        collection(handle: \$handle) {
          products(first: 10) {
            edges {
              node {
                title
                handle
                images(first: 1) {
                  edges {
                    node {
                      url
                    }
                  }
                }
                variants(first: 1) {
                  edges {
                    node {
                      price {
                        amount
                      }
                      compareAtPrice {
                        amount
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
      """;
      }

      final response = await http.post(
        Uri.parse('https://flutter-developer.myshopify.com/api/2024-01/graphql.json'),
        headers: {
          "X-Shopify-Storefront-Access-Token":
          "be51fad8bce68627b749e7c51bcab5d3",
          "Content-Type": "application/json"
        },
        body: jsonEncode({
          "query": query,
          "variables": handle == "all" ? {} : {"handle": handle}
        }),
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        var productEdges = handle == "all"
            ? jsonData['data']['products']['edges']
            : jsonData['data']['collection']['products']['edges'];

        products.value = productEdges.map((e) {
          var node = e['node'];

          var variant = node['variants']['edges'].isNotEmpty
              ? node['variants']['edges'][0]['node']
              : null;

          return {
            "title": node['title'],
            "handle": node['handle'],
            "image": node['images']['edges'].isNotEmpty
                ? node['images']['edges'][0]['node']['url']
                : null,
            "price": variant != null
                ? variant['price']['amount']
                : null,
            "originalPrice": (variant != null &&
                variant['compareAtPrice'] != null)
                ? variant['compareAtPrice']['amount']
                : null,
          };
        }).toList();
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
    } finally {
      isLoading(false);
    }
  }
}