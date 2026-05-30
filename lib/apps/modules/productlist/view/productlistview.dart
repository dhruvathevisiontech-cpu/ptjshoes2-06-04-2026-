import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/productdetails/view/productdetailsview.dart';
import 'package:ptjarena/apps/modules/productlist/controller/productlistcontroller.dart';
import 'package:ptjarena/colors/colortheam.dart';

import '../../productdetails/bindings/productdetailsbinding.dart';

class Productlistview extends GetView<Productlistcontroller> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return Obx(() {
      if (controller.collections.isEmpty) {
        return Center(child: CircularProgressIndicator());
      }
      return DefaultTabController(
        length: controller.collections.length,
        child: Builder(
          builder: (context) {
            final TabController tabController =
            DefaultTabController.of(context)!;
            tabController.addListener(() {
              if (!tabController.indexIsChanging) {
                var handle =
                controller.collections[tabController.index]['handle'];

                controller.fetchProducts(handle);
              }
            });
            return Scaffold(
              backgroundColor: Colorstheam.white,
              body: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverAppBar(
                      pinned: true,
                      floating: false,
                      backgroundColor: Colors.white,
                      elevation: 0,
                      leading: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.arrow_back),
                      ),
                      actions: [
                        SvgPicture.asset("asset/svg/Group.svg"),
                        SizedBox(width: screensize.width * 0.03),
                        SvgPicture.asset("asset/svg/heart.svg"),
                        SizedBox(width: screensize.width * 0.03)
                      ],
                      titleSpacing: 0.0,
                      surfaceTintColor: Colors.transparent,
                      scrolledUnderElevation: 0,
                      title: Text(
                        "PRODUCT",
                        style: TextStyle(
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                          fontWeight: FontWeight.w700,
                          fontSize: 20.sp,
                        ),
                      ),
                      iconTheme: IconThemeData(color: Colors.black),

                      /// 🔥 DYNAMIC TAB BAR
                      bottom: PreferredSize(
                        preferredSize: Size.fromHeight(45),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 6,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: TabBar(
                            isScrollable: true,
                            tabAlignment: TabAlignment.start,
                            indicatorColor: Colors.orange,
                            indicatorWeight: 3,
                            indicatorSize: TabBarIndicatorSize.label,
                            indicatorPadding:
                            EdgeInsets.symmetric(horizontal: 8),
                            labelColor: Colors.orange,
                            unselectedLabelColor: Colors.grey,
                            labelPadding:
                            EdgeInsets.symmetric(horizontal: 12),
                            labelStyle: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                            ),

                            /// 🔥 HERE IS THE MAGIC
                            tabs: controller.collections.map((c) {
                              return Tab(text: c['title']);
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ];
                },

                /// 🔥 DYNAMIC TAB VIEW
                body: TabBarView(
                  children: controller.collections.map((c) {
                    return buildProductGrid(c['handle']);
                  }).toList(),
                ),
              ),
            );
          },
        ),
      );
    });
  }
  Widget buildProductGrid(String day) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      if (controller.products.isEmpty) {
        return Center(child: Text("No Products Found"));
      }

      var products = controller.products;

      return GridView.builder(
        padding: EdgeInsets.all(10),
        physics: ClampingScrollPhysics(), // ✅ important
        itemCount: products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75, // 👈 controls total card height
        ),
        itemBuilder: (context, index) {
          var product = products[index];
          return GestureDetector(
            onTap: () {
              Get.to(
                    () => Productdetailsview(),
                binding: Productdetailsbinding(),
                arguments: {
                  "handle": product['handle'], // ✅ MUST EXIST
                },
              );
            },
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 165,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              product['image'],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
            
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.favorite_border, size: 18),
                          ),
                        ),
                      ],
                    )
                  ),
                  SizedBox(height: 8),
                  Text(
                    product['title'] ?? "",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: "GoogleSans",
                      color: Colorstheam.black
                    ),
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        "\$ ${product["price"]}",
                        style: TextStyle(
                          color: Colorstheam.orange,
                          fontFamily: "GoogleSans",
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 5),
                      if (product["originalPrice"] != null &&
                          product["originalPrice"].toString().isNotEmpty)
                        Text(
                          "\$${product["originalPrice"]}",
                          style: TextStyle(
                            color: Colorstheam.darkgrey1,
                            fontFamily: "GoogleSans",
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: Colorstheam.darkgrey1,
                            decorationThickness: 1,
                          ),
                        ),
                    ],
                  ),
                ],
              )
            ),
          );
        },
      );
    });
  }
}