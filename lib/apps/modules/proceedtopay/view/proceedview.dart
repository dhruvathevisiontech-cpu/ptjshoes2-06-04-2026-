import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/proceedtopay/controller/proceedcontroller.dart';
import 'package:ptjarena/colors/colortheam.dart';
import '../../../routes/app_pages.dart';

class Proceedview extends GetView<Proceedcontroller> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Size screensize = MediaQuery.of(context).size;
    return PopScope(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
              onPressed: (){
                Get.offNamed(Routes.ADD_ADDRESS);
              },
              icon: Icon(Icons.arrow_back)),
          centerTitle: false,
          title: Text(
            "VIEW CART",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 18.sp,
            ),
          ),
        ),
        body: Stack(
          children: [
            Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.03,right: screensize.width *0.03),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      controller.address.firstName ?? "",
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          fontFamily: "GoogleSans",
                          color: Colorstheam.black
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screensize.height * 0.002,),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.03,right: screensize.width *0.03),
                  child: Row(
                    children: [
                      Icon(
                        Icons.radio_button_checked,
                        color: Colorstheam.orange,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.address.fullAddress ?? "",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontFamily: "GoogleSans",
                            fontWeight: FontWeight.w400,
                            color: Colorstheam.greytext,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                        },
                        style: TextButton.styleFrom(
                          minimumSize: Size(56, 20),
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                            side: BorderSide(color: Colorstheam.greytext),
                          ),
                        ),
                        child: Text(
                          "Change",
                          style: TextStyle(
                            fontFamily: "GoogleSans",
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                            color: Colorstheam.greytext,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Obx((){
                    return ListView.builder(
                      itemCount: controller.cartItems.length,
                      itemBuilder: (context, index) {
                        var item = controller.cartItems[index];
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 100.w,
                                height: 100.h,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colorstheam.lightgrey, // 🔥 border color
                                    width: 1, // 🔥 border thickness
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    item["image"] ?? "",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item["title"] ?? "",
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
                                          "\$${item["price"]}",
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            fontFamily: "GoogleSans",
                                            color: Colorstheam.orange,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          "\$84.99", // optional strike price
                                          style: TextStyle(
                                              decoration: TextDecoration.lineThrough,
                                              color: Colorstheam.darkgrey1,
                                              fontSize: 8.sp,
                                              fontFamily: "GoogleSans",
                                              fontWeight: FontWeight.w400
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Padding(
                                      padding: EdgeInsets.only(left: 0),
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Container(
                                          width: 120.w,
                                          height: 40.h,
                                          decoration: BoxDecoration(
                                            border: Border.all(color: Colorstheam.lightgrey,width: 1),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  int currentQty = item["quantity"];
                                                  controller.updateCartQuantity(
                                                    item["id"],
                                                    currentQty - 1,
                                                  );
                                                },
                                                child: Container(
                                                  width: 40.w,
                                                  height: 40.h,
                                                  decoration: BoxDecoration(
                                                    border: Border(
                                                      right: BorderSide(
                                                        color: Colorstheam.lightgrey,
                                                        width: 1.0,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Icon(Icons.remove, size: 18),
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded( // ✅ AUTO CENTER SPACE
                                                child: Center(
                                                  child: Text(
                                                    item["quantity"].toString(),
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        fontFamily: "GoogleSans",
                                                        fontWeight: FontWeight.w500,
                                                        color: Colorstheam.orange
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              GestureDetector(
                                                onTap: () {
                                                  int currentQty = item["quantity"];
                                                  controller.updateCartQuantity(
                                                    item["id"],
                                                    currentQty + 1,
                                                  );
                                                },

                                                child: Container(
                                                  width: 40.w,
                                                  height: 40.h,
                                                  decoration: BoxDecoration(
                                                    border: Border(
                                                      left: BorderSide(
                                                        color: Colorstheam.lightgrey,
                                                        width: 1.0,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Icon(Icons.add, size: 18),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap:(){
                                      controller.removeFromCart(item["id"]);
                                    },
                                    child: Icon(
                                        Icons.delete_outlined,
                                        color: Colorstheam.bggrey,
                                        size: 20),
                                  ),
                                  SizedBox(height: 20),
                                  Text(
                                    "\$${(double.parse(item["price"].toString()) * item["quantity"]).toStringAsFixed(2)}",
                                    style: TextStyle(
                                      color: Colorstheam.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    );
                  })
                ),
              ],
            ),
            Obx(() {
              if (controller.cartItems.isEmpty) {
                return SizedBox(); // ❌ hide when empty
              }
              return Positioned(
                bottom: 100,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(16),
                  color: Colorstheam.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(color: Colorstheam.lightgrey),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "MRP",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: Colorstheam.greytext,
                            ),
                          ),
                          Text(
                            "\$ ${controller.formattedTotalPrice}",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: Colorstheam.greytext,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Delivery Charges",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: Colorstheam.greytext,
                            ),
                          ),
                          Text(
                            "\$ 0.00",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: Colorstheam.greytext,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Estimated Total",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: Colorstheam.black,
                            ),
                          ),
                          Text(
                            "\$ ${controller.formattedTotalPrice}",
                            style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: Colorstheam.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            Obx(() {
              bool isEmpty = controller.cartItems.isEmpty;
              return Positioned(
                bottom: 09,
                left: 10,
                right: 10,
                child: SafeArea(
                  child: GestureDetector(
                    onTap: () {
                      if (isEmpty) {
                        // Get.back(); // 🔥 Return to shop
                        Get.toNamed(
                          Routes.ADD_ADDRESS,
                          arguments: {
                            "cart": controller.cartItems, // ✅ PASS CART HERE
                          },
                        );
                      } else {
                        Get.toNamed(
                          Routes.ADD_ADDRESS,
                          arguments: {
                            "cart": controller.cartItems, // ✅ PASS CART HERE
                          },
                        );
                      }
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colorstheam.orange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text("Proceed to Pay ${"\$ ${controller.formattedTotalPrice}"}",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: "GoogleSans",
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

}