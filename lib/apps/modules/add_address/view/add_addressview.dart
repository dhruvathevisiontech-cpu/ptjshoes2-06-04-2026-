import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/add_address/controller/add_addresscontroller.dart';
import 'package:ptjarena/colors/colortheam.dart';

import '../../../routes/app_pages.dart';

class AddAddressview extends GetView<AddAddresscontroller> {
  const AddAddressview({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Size screensize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.VIEWCART);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
              onPressed: (){
                Get.offNamed(Routes.VIEWCART);
              },
              icon: Icon(Icons.arrow_back)),
          centerTitle: false,
          title: Text(
            "ADDRESS",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 18.sp,
            ),
          ),
        ),
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.offAllNamed(Routes.SAVEADDRESS);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colorstheam.orange,width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: screensize.width * 0.04),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "+ Add a new address",
                            style: TextStyle(
                              color: Colorstheam.orange,
                              fontFamily: "GoogleSans",
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Deliver to:",
                    style: TextStyle(
                      color: Colorstheam.black,
                      fontFamily: "GoogleSans",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),
                  Expanded(
                    child: Obx(() {
                      if (controller.isLoading.value) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (controller.addresses.isEmpty) {
                        return Center(child: Text("No addresses found"));
                      }
                      return ListView.separated(
                        itemCount: controller.addresses.length,
                        separatorBuilder: (_, __) => Divider(),
                        itemBuilder: (context, index) {
                          var item = controller.addresses[index];
                          return InkWell(
                            onTap: () => controller.selectAddress(index),
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            child: Obx((){
                              bool isSelected = controller.selectedIndex.value == index;
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    isSelected
                                        ? Icons.radio_button_checked
                                        : Icons.radio_button_off,
                                    color: isSelected
                                        ? Colorstheam.orange
                                        : Colorstheam.greytext,
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (item.firstName.isNotEmpty)
                                          Text(
                                            item.firstName,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16.sp,
                                              color: Colorstheam.black,
                                            ),
                                          ),
                                        SizedBox(height: 5),
                                        Text(
                                          item.fullAddress,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: Colorstheam.greytext,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          item.phone,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: Colorstheam.greytext,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [

                                      // ✏️ CHANGE BUTTON
                                      TextButton(
                                        onPressed: () async {
                                          final result = await Get.toNamed(
                                            Routes.EDITADDRESS,
                                            arguments: item,
                                          );

                                          if (result == true) {
                                            controller.fetchAddresses(); // refresh
                                          }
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

                                      SizedBox(width: 6),

                                      // ❌ REMOVE BUTTON
                                      TextButton(
                                        onPressed: () {
                                          controller.deleteAddress(item.id);
                                        },
                                        style: TextButton.styleFrom(
                                          minimumSize: Size(56, 20),
                                          padding: EdgeInsets.zero,
                                          backgroundColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(4),
                                            side: BorderSide(color: Colors.red),
                                          ),
                                        ),
                                        child: Text(
                                          "Remove",
                                          style: TextStyle(
                                            fontFamily: "GoogleSans",
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                  // TextButton(
                                  //   onPressed: () async{
                                  //     final result = await Get.offAllNamed(
                                  //       Routes.EDITADDRESS,
                                  //       arguments: item,
                                  //     );
                                  //     if (result == true) {
                                  //       controller.fetchAddresses(); // 🔥 refresh API
                                  //     }
                                  //   },
                                  //   style: TextButton.styleFrom(
                                  //     minimumSize: Size(56, 20), // 👈 width, height
                                  //     padding: EdgeInsets.zero,
                                  //     backgroundColor: Colors.transparent,
                                  //     shape: RoundedRectangleBorder(
                                  //       borderRadius: BorderRadius.circular(4),
                                  //       side: BorderSide(color: Colorstheam.greytext),
                                  //     ),
                                  //   ),
                                  //   child: Text(
                                  //       "Change",
                                  //       style: TextStyle(
                                  //         fontFamily: "GoogleSans",
                                  //         fontSize: 10.sp,
                                  //         fontWeight: FontWeight.w400,
                                  //         color: Colorstheam.greytext
                                  //       ),
                                  //   ),
                                  // )
                                ],
                              );
                            }
                            ),
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 10,
              left: 16,
              right: 16,
              child: SafeArea(
                child: GestureDetector(
                  onTap: () {
                    if (controller.selectedIndex.value == -1) {
                      Get.snackbar("Error", "Please select an address");
                      return;
                    }

                    var selected = controller.addresses[controller.selectedIndex.value];

                    Get.toNamed(
                      Routes.PROCEEDTOPAY,
                      arguments: {
                        "address": selected,
                        "cart": controller.cartItems,
                        "cartId": controller.cartId, // ✅ ADD THIS
                      },
                    );
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colorstheam.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "Proceed to Pay",
                        style: TextStyle(
                          color: Colorstheam.white,
                          fontWeight: FontWeight.w600,
                          fontFamily: "GoogleSans",
                          fontSize: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}