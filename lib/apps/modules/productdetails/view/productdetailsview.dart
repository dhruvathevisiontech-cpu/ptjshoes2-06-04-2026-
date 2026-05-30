import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:ptjarena/apps/modules/productdetails/controller/productdetailscontroller.dart';
import '../../../../colors/colortheam.dart';
import '../../../routes/app_pages.dart';
import '../../viewcart/view/viewcartview.dart';

class Productdetailsview extends GetView<Productdetailscontroller> {
  Productdetailsview({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Size  screensize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.PRODUCTLIST);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Obx(() {
            if (controller.product.isEmpty) {
              return Text("Loading...");
            }
            return Text(
              controller.product['title'] ?? "Product Detail",
              style: TextStyle(
                  color: Colorstheam.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: "GoogleSans",
                  fontSize: 16.sp
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            );
          }),
          centerTitle: false,
          titleSpacing: 0,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0, // 🔥 IMPORTANT
          surfaceTintColor: Colors.transparent, // 🔥 IMPORTANT
          iconTheme: IconThemeData(color: Colors.black),
          actions: [
            SvgPicture.asset("asset/svg/Group1.svg"),
            SizedBox(width: screensize.width * 0.03),
            SvgPicture.asset("asset/svg/heart.svg"),
            SizedBox(width: screensize.width * 0.03)
          ],
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }
          var product = controller.product;
          if (product.isEmpty || product['images'] == null) {
            return Center(child: Text("No Data Found"));
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 300,
                  child: Obx((){
                      return PageView.builder(
                        controller: controller.pageController,
                        itemCount: (product['images'] ?? []).length,
                        onPageChanged: (index) {
                          controller.currentIndex.value = index;
                        },
                        itemBuilder: (context, index) {
                          return Image.network(
                            (product['images'] ?? [])[index],
                            fit: BoxFit.cover,
                          );
                        },
                      );
                    }
                  ),
                ),
                SizedBox(height: 15),
                Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate((product['images'] ?? []).length, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: controller.currentIndex.value == index ? 10 : 10,
                        height: controller.currentIndex.value == index ? 10 : 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: controller.currentIndex.value == index
                              ? Colorstheam.orange
                              : Colors.transparent,
                          border: Border.all(
                            color: controller.currentIndex.value == index
                                ? Colorstheam.orange
                                : Colorstheam.orange, // 👈 border color
                            width: 1.5,
                          ),
                        ),
                      );
                    }),
                  );
                }),
                SizedBox(height: 15),
                SizedBox(
                  height: 70,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (product['images'] ?? []).length,
                    itemBuilder: (context, index) {
                      return Obx(() {
                        bool isSelected = controller.currentIndex.value == index;
                        return GestureDetector(
                          onTap: () {
                            controller.pageController.jumpToPage(index);
                            controller.currentIndex.value = index;
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: screensize.width * 0.02,
                              right: screensize.width * 0.02,
                            ),
                            child: Container(
                              height: 80,
                              width: 80,
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: isSelected
                                      ? Colorstheam.orange // ✅ selected
                                      : Colorstheam.lightgrey, // ✅ unselected
                                  width: isSelected ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Image.network(
                                (product['images'] ?? [])[index],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      });
                    },
                  ),
                ),
                SizedBox(height: 15),
                Padding(
                  padding:  EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product['title'],
                          style: TextStyle(
                            fontFamily: "GoogleSans",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colorstheam.black
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "asset/svg/star.svg",
                            height: 11,
                            width: 12,
                          ),
                          SizedBox(width: screensize.width * 0.005,),
                          Text("4.9",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                              color: Colorstheam.darkgrey1
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding:  EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Row(
                    children: [
                      Text(
                        "\$${product['price']}",
                        style: TextStyle(
                          color: Colorstheam.orange,
                          fontFamily: "GoogleSans",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 8),
                      if (product["originalPrice"] != null)
                        Text(
                          "\$${product["originalPrice"]}",
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            decorationColor: Colorstheam.darkgrey1,
                            color: Colorstheam.darkgrey1,
                            fontFamily: "GoogleSans",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Color :",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: "GoogleSans",
                        color: Colorstheam.black
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 08),
                Obx(() {
                  return Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.02),
                    child: Align(
                      alignment: Alignment.centerLeft, // ✅ FIX
                      child: Wrap(
                        alignment: WrapAlignment.start,
                        spacing: 10,
                        children: controller.colors.map<Widget>((color) {
                          bool isSelected = controller.selectedColor.value == color;
                          return GestureDetector(
                            onTap: () {
                              controller.selectedColor.value = color;
                              controller.selectVariant(); // 🔥 ADD THIS
                            },
                            child: Container(
                              width: 117.w,
                              height: 40.h,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: isSelected ? Colors.black : Colors.grey,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center( // this is fine
                                child: Text(
                                  color,
                                  style: TextStyle(
                                    fontFamily: "GoogleSans",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14.sp,
                                    color: Colorstheam.darkgrey1,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                }),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Size :",
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              fontFamily: "GoogleSans",
                              color: Colorstheam.black
                          ),
                        ),
                      ),
                      controller.product['sizeChart'] != null &&
                          controller.product['sizeChart'] != "" ?
                      GestureDetector(
                        onTap: () {
                          var url = controller.product['sizeChart'];
                          if (url != null && url != "") {
                            showDialog(
                              context: context,
                              barrierColor: Colors.black,
                              builder: (_) {
                                return Scaffold(
                                  backgroundColor: Colors.white,
                                  body: Stack(
                                    children: [
                                      Center(
                                        child: InteractiveViewer(
                                          minScale: 0.5,
                                          maxScale: 4,
                                          child: Image.network(
                                            url,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 40,
                                        right: 20,
                                        child: IconButton(
                                          icon: Icon(Icons.close, color: Colors.black),
                                          onPressed: () => Get.back(),
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            );
                          } else {
                            Get.snackbar("Error", "Size chart not available");
                          }
                        },
                        child: Row(
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: SvgPicture.asset(
                                "asset/svg/Frame.svg",
                                height: 15.h,
                                width: 15.h,
                              )
                            ),
                            SizedBox(width: screensize.width * 0.01,),
                            Text(
                              "Size Chart",
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "GoogleSans",
                                  color: Colorstheam.greytext
                              ),
                            ),
                          ],
                        ),
                      ):SizedBox(),
                    ],
                  ),
                ),
                SizedBox(height: 08),
                Obx(() {
                  return Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: controller.sizes.map<Widget>((size) {
                          bool isSelected = controller.selectedSize.value == size;
                          var variant = controller.variants.firstWhere(
                                (v) {
                              var options = v["options"];
                              if (options == null) return false;

                              var sizeOption = options.firstWhere(
                                    (o) => o['name'] == "Size",
                                orElse: () => {},
                              );

                              return sizeOption['value'] == size;
                            },
                            orElse: () => {},
                          );

                          bool isAvailable = variant["available"] == true;
                          return GestureDetector(
                              onTap: isAvailable
                                  ? () {
                                controller.selectedSize.value = size;
                                controller.selectVariant();
                              }
                                  : null,
                            child: Stack(
                              children: [
                                Container(
                                  width: 60.w,
                                  height: 40.h,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected ? Colors.black : Colors.grey,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                    color: isSelected
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                  child: Text(
                                    size,
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.black,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),

                                /// ❌ SLASH WHEN NOT AVAILABLE
                                if (!isAvailable)
                                  Positioned.fill(
                                    child: Center(
                                      child: Transform.rotate(
                                        angle: -0.5, // 🔥 diagonal slash
                                        child: Container(
                                          width: 70,
                                          height: 2,
                                          color: Colorstheam.darkgrey1,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            )
                          );
                        }).toList(),
                      ),
                    ),
                  );
                }),
                // SizedBox(height: 08),
                // Obx(() {
                //   return Padding(
                //     padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                //     child: Align(
                //       alignment: Alignment.topLeft,
                //       child: Container(
                //         width: 120.w,
                //         height: 40.h,
                //         decoration: BoxDecoration(
                //           border: Border.all(color: Colorstheam.lightgrey,width: 1),
                //           borderRadius: BorderRadius.circular(8),
                //         ),
                //         child: Row(
                //           children: [
                //             GestureDetector(
                //               onTap: controller.decrementQty,
                //               child: Container(
                //                 width: 40.w,
                //                 height: 40.h,
                //                 decoration: BoxDecoration(
                //                   border: Border(
                //                     right: BorderSide(
                //                       color: Colorstheam.lightgrey,
                //                       width: 1.0,
                //                     ),
                //                   ),
                //                 ),
                //                 child: Icon(Icons.remove, size: 18),
                //               ),
                //             ),
                //             SizedBox(width: 10),
                //             Expanded( // ✅ AUTO CENTER SPACE
                //               child: Center(
                //                 child: Text(
                //                   controller.quantity.value.toString(),
                //                   style: TextStyle(
                //                       fontSize: 16,
                //                       fontFamily: "GoogleSans",
                //                       fontWeight: FontWeight.w500,
                //                       color: Colorstheam.orange
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             SizedBox(width: 10),
                //             GestureDetector(
                //               onTap: controller.incrementQty,
                //               child: Container(
                //                 width: 40.w,
                //                 height: 40.h,
                //                 decoration: BoxDecoration(
                //                   border: Border(
                //                     left: BorderSide(
                //                       color: Colorstheam.lightgrey,
                //                       width: 1.0,
                //                     ),
                //                   ),
                //                 ),
                //                 child: Icon(Icons.add, size: 18),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //     ),
                //   );
                // }),
                SizedBox(height: 08),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Text(
                    "Each pair of cleats gets 2 pairs of custom insoles and a reusable cleat bag for FREE!",
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: "GoogleSans",
                        color: Colorstheam.orange
                    ),
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(
                      top: screensize.height * 0.01,
                      left: screensize.width * 0.02,
                      right: screensize.width * 0.02,
                    ),
                    child: Obx(() {
                      bool isAvailable = controller.isSelectedVariantAvailable;

                      return GestureDetector(
                        onTap: isAvailable
                            ? () async {
                          var variant = controller.selectedVariant.value;

                          if (variant.isEmpty || variant["id"] == null) {
                            Get.snackbar("Error", "Please select color & size");
                            return;
                          }

                          try {
                            controller.isLoading(true); // 🔥 start loading

                            await controller.cartController.addToCart(
                              variant["id"].toString(),
                              controller.quantity.value, // ✅ FIXED
                            );

                            Get.snackbar("Success", "Added to cart");

                            // 👉 OPTIONAL navigation
                            Get.to(() => Viewcartview());

                          } catch (e) {
                            Get.snackbar("Error", e.toString());
                          } finally {
                            controller.isLoading(false); // 🔥 stop loading
                          }
                        }
                            : null,
                        child: Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: isAvailable
                                ? Colorstheam.orange
                                : Colors.grey, // ✅ GREY WHEN SOLD OUT
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              isAvailable ? "Add to Cart" : "Sold Out", // ✅ TEXT CHANGE
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      );
                    })
                ),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Description :",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: "GoogleSans",
                          color: Colorstheam.black
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 04),
                Obx(() {
                  final description = controller.product['description'] ?? "";
                  bool isLong = description.length > 120;
                  return Padding(
                    padding: EdgeInsets.only(
                      left: screensize.width * 0.02,
                      right: screensize.width * 0.02,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShaderMask(
                          shaderCallback: (rect) {
                            return LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: controller.isExpanded.value
                                  ? [Colors.black, Colors.black] // full visible
                                  : [Colors.black, Colors.transparent], // fade
                            ).createShader(rect);
                          },
                          blendMode: BlendMode.dstIn,
                          child: Text(
                            description,
                            maxLines: controller.isExpanded.value ? null : 3,
                            overflow: controller.isExpanded.value
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontFamily: "GoogleSans",
                              color: Colorstheam.darkgrey1,
                            ),
                          ),
                        ),

                        SizedBox(height: 5),
                        if (isLong)
                          GestureDetector(
                            onTap: controller.toggleDescription,
                            child: Text(
                              controller.isExpanded.value
                                  ? "Read Less"
                                  : "Read More",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Colorstheam.darkgrey1,
                                fontFamily: "GoogleSans",
                                decoration: TextDecoration.underline,
                                decorationColor: Colorstheam.darkgrey1,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 08),
                Obx(() {
                  final material = controller.product["material"];
                  if (material == null || material.toString().trim().isEmpty) {
                    return SizedBox();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: screensize.width * 0.02),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "Product Material :",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              fontFamily: "GoogleSans",
                              color: Colorstheam.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 4),

                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: screensize.width * 0.02),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              shaderCallback: (rect) {
                                return LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: controller.isExpanded1.value
                                      ? [Colors.black, Colors.black]
                                      : [Colors.black, Colors.transparent],
                                ).createShader(rect);
                              },
                              blendMode: BlendMode.dstIn,
                              child: Text(
                                material,
                                maxLines: controller.isExpanded1.value ? null : 3,
                                overflow: controller.isExpanded1.value
                                    ? TextOverflow.visible
                                    : TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "GoogleSans",
                                  color: Colorstheam.darkgrey1,
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            GestureDetector(
                              onTap: controller.toggleDescription1,
                              child: Text(
                                controller.isExpanded1.value
                                    ? "Read Less"
                                    : "Read More",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colorstheam.darkgrey1,
                                  fontFamily: "GoogleSans",
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colorstheam.darkgrey1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
                SizedBox(height: 08),
                (controller.product["material"] != null &&
                    controller.product["material"].toString().trim().isNotEmpty)?
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                      child: Container(
                        height: 50.h,
                        width: 360.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colorstheam.orange),
                          borderRadius: BorderRadius.circular(8,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: screensize.width * 0.02,),
                              Image.asset("asset/image/shoe.png"),
                              SizedBox(width: screensize.width * 0.02,),
                              Text(
                                "Type of Cleat: ",
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    fontFamily: "GoogleSans",
                                    color: Colorstheam.black
                                ),
                              ),
                              SizedBox(width: screensize.width * 0.02,),
                              Expanded(
                                child: Text(
                                    product["typeOfCleat"],
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16.sp,
                                      fontFamily: "GoogleSans",
                                      color: Colorstheam.black
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screensize.height * 0.01,),
                    Padding(
                      padding: EdgeInsets.only(left: screensize.width * 0.02),
                      child: Container(
                        height: 50.h,
                        width: 360.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colorstheam.orange),
                          borderRadius: BorderRadius.circular(8,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: screensize.width * 0.02,),
                              Image.asset("asset/image/Frame1.png"),
                              SizedBox(width: screensize.width * 0.02,),
                              Text(
                                "Shoe Material: ",
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    fontFamily: "GoogleSans",
                                    color: Colorstheam.black
                                ),
                              ),
                              SizedBox(width: screensize.width * 0.02,),
                              Expanded(
                                child: Text(
                                  product["shoeMaterial"],
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16.sp,
                                      fontFamily: "GoogleSans",
                                      color: Colorstheam.black
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screensize.height * 0.01,),
                    Padding(
                      padding: EdgeInsets.only(left: screensize.width * 0.02),
                      child: Container(
                        height: 50.h,
                        width: 360.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colorstheam.orange),
                          borderRadius: BorderRadius.circular(8,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: screensize.width * 0.02,),
                              Image.asset("asset/image/lacing.png"),
                              SizedBox(width: screensize.width * 0.02,),
                              Text(
                                "Lacing: ",
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    fontFamily: "GoogleSans",
                                    color: Colorstheam.black
                                ),
                              ),
                              SizedBox(width: screensize.width * 0.02,),
                              Expanded(
                                child: Text(
                                  product["lacing"],
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16.sp,
                                      fontFamily: "GoogleSans",
                                      color: Colorstheam.black
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screensize.height * 0.01,),
                    Padding(
                      padding: EdgeInsets.only(left: screensize.width * 0.02),
                      child: Container(
                        height: 50.h,
                        width: 360.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colorstheam.orange),
                          borderRadius: BorderRadius.circular(8,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: screensize.width * 0.02,),
                              Image.asset("asset/image/insole.png"),
                              SizedBox(width: screensize.width * 0.02,),
                              Text(
                                "Insole Removable: ",
                                style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    fontFamily: "GoogleSans",
                                    color: Colorstheam.black
                                ),
                              ),
                              SizedBox(width: screensize.width * 0.02,),
                              Expanded(
                                child: Text(
                                  product["insoleRemovable"],
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16.sp,
                                      fontFamily: "GoogleSans",
                                      color: Colorstheam.black
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  ],
                ):SizedBox(),
                SizedBox(height: 08),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Customer Reviews :",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: "GoogleSans",
                          color: Colorstheam.black
                      ),
                    ),
                  ),
                ),
                Obx(() {
                  final avg = controller.avgRating;
                  final breakdown = controller.ratingBreakdown;
                  final total = controller.reviews.length;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: screensize.height * 0.01,),
                      Padding(
                        padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                        child: Row(
                          children: [
                            buildStars(avg),
                            SizedBox(width: 10),
                            Text("${avg.toStringAsFixed(1)} out of 5",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: "GoogleSans",
                                    fontWeight: FontWeight.w400,
                                    color: Colorstheam.black,
                                    decoration: TextDecoration.underline
                                )),
                          ],
                        ),
                      ),
                      SizedBox(height: screensize.height * 0.01,),
                      Padding(
                        padding:  EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                        child: Text(
                            "Based on $total reviews",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFamily: "GoogleSans",
                              fontSize: 14.sp,
                              color: Colorstheam.darkgrey1
                            ),
                        ),
                      ),
                      SizedBox(height: screensize.height * 0.01,),
                      Padding(
                        padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                        child: Text("Collected by Judge.me",
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400,
                                color: Colorstheam.orange,
                                decoration: TextDecoration.underline,
                                decorationColor: Colorstheam.orange
                            )),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsets.only(
                          left: screensize.width * 0.02,
                          right: screensize.width * 0.02,
                        ),
                        child: Column(
                          children: [5,4,3,2,1].map((star) {
                            int count = breakdown[star]!;
                            double percent = total == 0 ? 0 : count / total;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  Flexible(
                                    flex: 2,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(5, (index) {
                                        return Icon(
                                          index < star ? Icons.star : Icons.star_border,
                                          size: 25,
                                          color: Colors.amber,
                                        );
                                      }),
                                    ),
                                  ),
                                  SizedBox(width: screensize.width * 0.03),
                                  Expanded(
                                    flex: 3,
                                    child: LinearProgressIndicator(
                                      value: percent,
                                      minHeight: 18,
                                      backgroundColor: Colors.grey.shade300,
                                      valueColor: AlwaysStoppedAnimation(Colors.amber),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text("$count",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontFamily: "GoogleSans",
                                      fontWeight: FontWeight.w400,
                                      color: Colorstheam.black
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  );
                }),
                Obx(() {
                  if (controller.reviewLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (controller.reviews.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.all(16),
                      child: Text("No reviews yet"),
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildReviewItem(controller.reviews.first),
                      SizedBox(height: 10),
                      if (controller.reviews.length > 1)
                        GestureDetector(
                          onTap: () {
                            showAllReviewsBottomSheet(context);
                          },
                          child: Padding(
                            padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                            child: Text(
                              "Read more",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Colorstheam.darkgrey1,
                                fontFamily: "GoogleSans",
                                decoration: TextDecoration.underline,
                                decorationColor: Colorstheam.darkgrey1,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                }),
                SizedBox(height: 10),
                Padding(
                    padding: EdgeInsets.only(
                      left: screensize.width * 0.02,
                      right: screensize.width * 0.02,
                    ),
                    child: GestureDetector(
                      onTap: () async {
                      },
                      child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Colorstheam.orange,
                            borderRadius: BorderRadius.circular(8,
                            ),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Write a Review",
                              style: TextStyle(
                                color: Colorstheam.white,
                                fontFamily: "GoogleSans",
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                ),
                SizedBox(height: 10),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget buildReviewItem(dynamic review) {
    final name = review['reviewer']?['name'] ?? "User";
    final rating = review['rating'] ?? 0;
    final body = review['body'] ?? "";
    final images = review['pictures'] ?? [];
    return Container(
      padding: EdgeInsets.all(09),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey.shade300,
                child: SvgPicture.asset("asset/svg/profile.svg")
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: "GoogleSans",
                        fontSize: 17.sp,
                        color: Colorstheam.black,
                      ),
                    ),
                    SizedBox(height: 3),
                    buildStars(rating.toDouble()),
                    SizedBox(height: 3),
                    Text(
                      DateFormat('dd MMM yyyy').format(
                        DateTime.parse(review['created_at']),
                      ),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colorstheam.greytext,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          if (review['verified'] == "buyer")
            Text(
              "Verified Buyer",
              style: TextStyle(
                color: Colorstheam.green,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                fontFamily: "GoogleSans"
              ),
            ),
          SizedBox(height: 6),
          if (review['title'] != null && review['title'].toString().trim().isNotEmpty)
            Text(
              review['title'],
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700, // 🔥 bold title
                fontFamily: "GoogleSans",
                color: Colorstheam.black,
              ),
            ),
          SizedBox(height: 4),
          Text(
            body,
            style: TextStyle(
              fontSize: 13.sp,
              color: Colorstheam.greytext,
              fontWeight: FontWeight.w500,
              fontFamily: "GoogleSans"
            ),
          ),
          if (images.isNotEmpty) ...[
            SizedBox(height: 10),
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (context, i) {
                  final img = images[i]['urls']['small'];

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        img,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
  Widget buildStars(double rating) {
    return Row(
      children: List.generate(5, (index) {
        if (index < rating.floor()) {
          return Icon(Icons.star, color: Colorstheam.startyellow);
        } else if (index < rating) {
          return Icon(Icons.star_half, color: Colorstheam.startyellow);
        } else {
          return Icon(Icons.star_border, color: Colorstheam.startyellow);
        }
      }),
    );
  }
  void showAllReviewsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colorstheam.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "All Reviews",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontFamily: "GoogleSans",
                      fontWeight: FontWeight.bold,
                      color: Colorstheam.black
                    ),
                  ),

                  SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: controller.reviews.length,
                      itemBuilder: (context, index) {
                        final review = controller.reviews[index];
                        return buildReviewItem(review);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}