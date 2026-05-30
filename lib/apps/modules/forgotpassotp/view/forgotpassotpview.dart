import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/forgotpassotp/controller/forgotpassotpcontroller.dart';
import '../../../../colors/colortheam.dart';
import '../../../routes/app_pages.dart';

class Forgotpassotpview extends GetView<Forgotpassotpcontroller> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Size screenSize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.FORGOTPASS);
      },
      child: Scaffold(
        backgroundColor: Colorstheam.white,
        appBar: AppBar(
          backgroundColor: Colorstheam.white,
          leading: IconButton(
              onPressed: (){
                Get.offNamed(Routes.FORGOTPASS);
              },
              icon: Icon(Icons.arrow_back)),
        ),
        body: Column(
          children: <Widget>[
            Align(
              alignment: Alignment.center,
              child: Text(
                "Enter 6 Digit Code",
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
              "Enter 6 digit code that your receive on your email.",
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: "GoogleSans",
                  color: Colorstheam.darkgrey1
              ),
            ),
            SizedBox(height: screenSize.height * 0.04),
            Padding(
              padding: EdgeInsets.only(left: screenSize.width * 0.04,right: screenSize.width * 0.04),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 50,
                    height: 50,
                    child: TextField(
                      controller: controller.otpControllers1[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        counterText: "",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colorstheam.lightgrey)
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 5) {
                          FocusScope.of(context).nextFocus();
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: screenSize.height * 0.015,left: screenSize.width * 0.04),
              child: Align(
                alignment: Alignment.topLeft,
                child: RichText(
                  text: TextSpan(
                    text: "Email not received? ",
                    style: TextStyle(
                        color: Colorstheam.black,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: "GoogleSans"
                    ),
                    children: [
                      TextSpan(
                        text: "Resend code",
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
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(18.0),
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
                        "Continue",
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
            SizedBox(height: screenSize.height * 0.02,)
          ],
        ),
      ),
    );
  }
}
