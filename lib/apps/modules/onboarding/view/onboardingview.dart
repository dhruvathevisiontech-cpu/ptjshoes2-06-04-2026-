import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/onboarding/controller/onboardingcontroller.dart';
import 'package:ptjarena/apps/routes/app_pages.dart';
import 'package:ptjarena/colors/colortheam.dart';

class Onboardingview extends GetView<Onboardingcontroller> {
  Onboardingview({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  void _showExitBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          decoration: BoxDecoration(
            color: Colorstheam.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 5,
                margin: EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Text(
                "Exit App?",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: "GoogleSans",
                  color: Colorstheam.black,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Are you sure you want to close the app?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontFamily: "GoogleSans",
                  color: Colorstheam.darkgrey1,
                ),
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colorstheam.lightgrey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: "GoogleSans",
                          color: Colorstheam.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        SystemNavigator.pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colorstheam.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        "Exit",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: "GoogleSans",
                          color: Colorstheam.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("asset/image/backimage.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: PopScope(
        canPop: false, // ❌ prevent direct exit
        onPopInvoked: (didPop) async {
          if (didPop) return;

          _showExitBottomSheet(context);
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              Spacer(), // 👈 pushes everything below to bottom
              Padding(
                padding: EdgeInsets.only(bottom: screensize.height * 0.05),
                child: Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      TextButton(
                        onPressed: () {
                          controller.selectTab(0);
                          Get.offAllNamed(Routes.LOGIN);
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: controller.selectedIndex.value == 0
                              ? Colorstheam.orange
                              : Colorstheam.white,
                          foregroundColor: controller.selectedIndex.value == 0
                              ? Colorstheam.white
                              : Colorstheam.black,
                          minimumSize: Size(165, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                            "Login",
                            style: TextStyle(
                              fontFamily:"GoogleSans",
                              fontWeight: FontWeight.w500,
                              fontSize: 18.sp,
                            ),
                        ),
                      ),
        
                      // 🔥 SIGNUP BUTTON
                      TextButton(
                        onPressed: () {
                          controller.selectTab(1);
                          Get.offAllNamed(Routes.CREATEACCOUNT);
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: controller.selectedIndex.value == 1
                              ? Colorstheam.orange
                              : Colorstheam.white,
                          foregroundColor: controller.selectedIndex.value == 1
                              ? Colorstheam.white
                              : Colorstheam.black,
                          minimumSize: Size(165, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                            "Signup",
                          style: TextStyle(
                            fontFamily:"GoogleSans",
                            fontWeight: FontWeight.w500,
                            fontSize: 18.sp,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}