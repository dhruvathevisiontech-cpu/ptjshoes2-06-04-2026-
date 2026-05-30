import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/createaccotp/controller/createaccotpcontroller.dart';
import 'package:ptjarena/colors/colortheam.dart';
import '../../../routes/app_pages.dart';

class Createaccotpview extends GetView<Createaccotpcontroller> {
  const Createaccotpview({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final data = Get.arguments;
    Size screenSize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.CREATEACCOUNT);
      },
      child: Scaffold(
        backgroundColor: Colorstheam.white,
          appBar: AppBar(
            backgroundColor: Colorstheam.white,
            leading: IconButton(
                onPressed: (){
                  Get.offNamed(Routes.CREATEACCOUNT);
                },
                icon: Icon(Icons.arrow_back)),
          ),
        body: Column(
          children: <Widget>[
            Align(
              alignment: Alignment.center,
              child: Text(
                "Verify Your Phone Number",
                style: TextStyle(
                    fontFamily: "GoogleSans",
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                    color: Colorstheam.black
                ),
              ),
            ),
            SizedBox(height: screenSize.height * 0.01,),
            Text(
              controller.otpMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: "GoogleSans",
                  color: Colorstheam.darkgrey1
              ),
            ),
            SizedBox(height: screenSize.height * 0.01,),
            Obx(() => controller.isPhone.value ?
            Padding(
              padding: EdgeInsets.only(left: screenSize.width * 0.04),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Phone Number",
                  style: TextStyle(
                      fontFamily: "GoogleSans",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Colorstheam.darkgrey1
                  ),
                ),
              ),
            ):Padding(
              padding: EdgeInsets.only(left: screenSize.width * 0.04),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Email",
                  style: TextStyle(
                      fontFamily: "GoogleSans",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Colorstheam.darkgrey1
                  ),
                ),
              ),
            )
            ),
            Obx(() {
              return controller.isPhone.value
                  ? Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colorstheam.white,
                        border: Border.all(color: Colorstheam.lightgrey),
                        boxShadow: [
                          BoxShadow(
                            color: Colorstheam.black.withOpacity(0.15),
                            blurRadius: 10,
                            spreadRadius: 1,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IgnorePointer(
                        child: CountryCodePicker(
                          initialSelection: controller.countryFlag,
                          showFlag: true,
                          showCountryOnly: false,
                          showOnlyCountryWhenClosed: false,
                          alignLeft: false,
                          padding: EdgeInsets.zero,
                          margin: EdgeInsets.zero,
                          textStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          onChanged: (_) {},
                        ),
                      ),
                      Expanded(
                        child: Text(
                          controller.value,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],),),
                  )
                  : Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colorstheam.white,
                        border: Border.all(color: Colorstheam.lightgrey),
                        boxShadow: [
                          BoxShadow(
                            color: Colorstheam.black.withOpacity(0.15),
                            blurRadius: 10,
                            spreadRadius: 1,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.email_outlined, color: Colors.grey),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.value,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                                  ),
                                ),
                  );
            }),
            Spacer(),
            Padding(
              padding: EdgeInsets.only(top: screenSize.height * 0.02,left: 0),
              child: RichText(
                text: TextSpan(
                  text: "or login with ",
                  style: TextStyle(
                      color: Colorstheam.black,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: "GoogleSans"
                  ),
                  children: [
                    TextSpan(
                      text: "Google",
                      style: TextStyle(
                          color: Colorstheam.orange,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline,
                          fontFamily: "GoogleSans"
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {

                        },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                  onTap: () {
                  },
                  child: Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colorstheam.orange,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Center(
                      child: Text(
                        "Verification Code",
                        style: TextStyle(
                          color: Colorstheam.white,
                          fontFamily: "GoogleSans",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  )
              ),
            ),
            SizedBox(height: screenSize.height * 0.05,)
          ],
        )
      ),
    );
  }
}