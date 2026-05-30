import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/forgotpassword/controller/forgotpasscontroller.dart';
import 'package:ptjarena/colors/colortheam.dart';
import '../../../routes/app_pages.dart';

class Forgotpassview extends GetView<Forgotpasscontroller> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Size screensize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.LOGIN);
      },
      child: Scaffold(
        backgroundColor: Colorstheam.white,
        appBar: AppBar(
          backgroundColor: Colorstheam.white,
          leading: IconButton(
              onPressed: (){
                Get.offNamed(Routes.LOGIN);
              },
              icon: Icon(Icons.arrow_back)),
        ),
        body: Column(
          children: <Widget>[
            SizedBox(height: screensize.height * 0.02),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Forget Password",
                style: TextStyle(
                    fontFamily: "GoogleSans",
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                    color: Colorstheam.black
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: screensize.width * 0.03,right: screensize.width * 0.03),
              child: Text(
                "Enter your email / Phone for the verification process. We will send 6 digits code to your email / Phone.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: "GoogleSans",
                  color: Colorstheam.darkgrey1,
                ),
              ),
            ),
            SizedBox(height: screensize.height * 0.02,),
            Padding(
              padding: EdgeInsets.only(left: screensize.width * 0.04),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Email / Phone",
                  style: TextStyle(
                      fontFamily: "GoogleSans",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Colorstheam.darkgrey1
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: screensize.width * 0.03,top: screensize.height * 0.01,right: screensize.width * 0.03),
              child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Obx((){
                    return TextFormField(
                      controller: controller.inputController,
                      onChanged: controller.onInputChanged,
                      validator: controller.validateEmailOrMobileField,
                      cursorColor: Colorstheam.black,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: Colorstheam.black,
                        fontFamily: "GoogleSans",
                      ),
                      decoration: InputDecoration(
                          hintText: "Enter email or mobile number",
                          hintStyle: TextStyle(
                              color: Colorstheam.lightgrey,
                              fontSize: 16.sp,
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w400
                          ),
                          errorText: controller.inputError.value.isEmpty
                              ? null
                              : controller.inputError.value,
                          suffixIcon: controller.inputController.text.isEmpty
                              ? null
                              : Icon(
                            controller.isInputValid.value
                                ? Icons.check_circle_outline
                                : Icons.error_outline,
                            color: controller.isInputValid.value
                                ? Colorstheam.green
                                : Colorstheam.red,
                          ),
                          prefixIconConstraints: BoxConstraints(
                            minWidth: 0,
                            minHeight: 0,
                          ),
                          prefixIcon: controller.isPhoneInput.value
                              ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(width: 8),
                              SizedBox(
                                height: 55,
                                child: CountryCodePicker(
                                  initialSelection: 'US',
                                  favorite: ['+1', 'US'],
                                  showCountryOnly: false,
                                  showOnlyCountryWhenClosed: false,
                                  hideMainText: false,
                                  showFlag: true,
                                  padding: EdgeInsets.zero,
                                  margin: EdgeInsets.zero,
                                  textStyle: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colorstheam.black,
                                  ),
                                  onChanged: (country) {
                                    controller.selectedCountryCode.value = country.dialCode ?? "+1";
                                    controller.selectedCountryCodeCode.value = country.code ?? "US";
                                  },
                                ),
                              ),
                              Container(
                                height: 20,
                                width: 1,
                                color: Colors.grey.shade400,
                              ),
                              SizedBox(width: 8),
                            ],
                          )
                              : null,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: BorderSide(
                              color: controller.inputController.text.isEmpty
                                  ? Colorstheam.grey
                                  : controller.isInputValid.value
                                  ? Colorstheam.green
                                  : Colorstheam.red,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: BorderSide(
                              color: controller.inputController.text.isEmpty
                                  ? Colorstheam.grey
                                  : controller.isInputValid.value
                                  ? Colorstheam.green
                                  : Colorstheam.red,
                            ),
                          ),
                          errorStyle: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: "GoogleSans",
                              color: Colorstheam.red
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: BorderSide(color: Colorstheam.red),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: BorderSide(color: Colorstheam.red),
                          ),
                          filled: true,
                          fillColor: Colorstheam.white
                      ),
                    );
                  })
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                  onTap: () {
                    controller.sendCode();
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
                        "Send Code",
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
            SizedBox(height: screensize.height * 0.05,)
          ],
        ),
      ),
    );
  }
}