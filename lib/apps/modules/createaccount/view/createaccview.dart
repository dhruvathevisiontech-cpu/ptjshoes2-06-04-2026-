// ignore_for_file: prefer_const_constructors_in_immutables
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/createaccount/controller/createacccontroller.dart';
import 'package:ptjarena/apps/routes/app_pages.dart';
import 'package:ptjarena/colors/colortheam.dart';

class CreateAccview extends GetView<CreateAcccontroller> {
  CreateAccview({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final CreateAcccontroller controller = Get.put(CreateAcccontroller());
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.ONBOARDING);
      },
      child: Scaffold(
          backgroundColor: Colorstheam.white,
          key: scaffoldKey,
          appBar: AppBar(
            backgroundColor: Colorstheam.white,
          ),
          body: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(height: screensize.height * 0.02),
                  Text(
                    "Create Your Account",
                    style: TextStyle(
                        fontFamily: "GoogleSans",
                        fontWeight: FontWeight.w600,
                        fontSize: 24.sp,
                        color: Colorstheam.black
                    ),
                  ),
                  Text(
                    "Provide your full name, and password to create your account and get started.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: "GoogleSans",
                      color: Colorstheam.darkgrey1,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.03),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "Full Name",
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
                        child: Obx(() {
                          return TextFormField(
                            controller: controller.firstNameController,
                            onChanged: controller.validateFirstNameLive,
                            validator: controller.validateFirstName,
                            cursorColor: Colorstheam.black,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                            ],
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: Colorstheam.black,
                              fontFamily: "GoogleSans",
                            ),
                            decoration: InputDecoration(
                              hintText: "Enter your full name",
                              hintStyle: TextStyle(
                                  color: Colorstheam.lightgrey,
                                  fontSize: 16.sp,
                                  fontFamily: "GoogleSans",
                                  fontWeight: FontWeight.w400
                              ),
                              errorText: controller.firstNameError.value.isEmpty
                                  ? null
                                  : controller.firstNameError.value,
                              suffixIcon: controller.firstNameController.text.isEmpty
                                  ? null
                                  : Icon(
                                controller.isFirstNameValid.value
                                    ? Icons.check_circle_outline
                                    : Icons.error_outline,
                                color: controller.isFirstNameValid.value
                                    ? Colorstheam.green
                                    : Colorstheam.red,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                                borderSide: BorderSide(
                                  color: controller.firstNameController.text.isEmpty
                                      ? Colorstheam.grey
                                      : controller.isFirstNameValid.value
                                      ? Colorstheam.green
                                      : Colorstheam.red,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                                borderSide: BorderSide(
                                  color: controller.firstNameController.text.isEmpty
                                      ? Colorstheam.grey
                                      : controller.isFirstNameValid.value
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
                              fillColor: Colors.white,
                            ),
                          );
                        })
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "Email / Phone No",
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
                          onChanged: (value) {
                            controller.detectInputType(value);
                            controller.validateEmailOrMobile(value);
                          },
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
                                        controller.selectedCountryCode.value = country.dialCode ?? "+91";
                                        controller.selectedCountryCodeCode.value = country.code ?? "IN";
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
                  Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "Password",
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
                      child: Obx((){
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: TextFormField(
                            cursorColor: Colorstheam.black,
                            onChanged: controller.validatePasswordLive,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: Colorstheam.black,
                              fontFamily: "GoogleSans",
                            ),
                            controller: controller.passwordController,
                            validator: controller.validatePassword,
                            obscureText: controller.isPasswordHidden.value,
                            decoration: InputDecoration(
                              hintText: "Enter your password",
                              hintStyle: TextStyle(
                                  color: Colorstheam.lightgrey,
                                  fontSize: 16.sp,
                                  fontFamily: "GoogleSans",
                                  fontWeight: FontWeight.w400
                              ),
                              errorText: controller.passwordError.value.isEmpty
                                  ? null
                                  : controller.passwordError.value,
                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (controller.passwordController.text.isNotEmpty)
                                    Icon(
                                      controller.isPasswordValid.value
                                          ? Icons.check_circle_outline
                                          : Icons.error_outline,
                                      color: controller.isPasswordValid.value
                                          ? Colorstheam.green
                                          : Colorstheam.red,
                                    ),
                                  IconButton(
                                    icon: Icon(
                                      controller.isPasswordHidden.value
                                          ? Icons.remove_red_eye_outlined
                                          : Icons.visibility_off_outlined,
                                    ),
                                    onPressed: controller.togglePassword,
                                  ),
                                ],
                              ),
                              errorStyle: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "GoogleSans",
                                  color: Colorstheam.red
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(7),
                                borderSide: BorderSide(
                                  color: controller.emailController.text.isEmpty
                                      ? Colorstheam.grey
                                      : controller.isPasswordValid.value
                                      ? Colorstheam.green
                                      : Colorstheam.red,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: controller.emailController.text.isEmpty
                                      ? Colorstheam.grey
                                      : controller.isPasswordValid.value
                                      ? Colorstheam.green
                                      : Colorstheam.red,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colorstheam.red),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colorstheam.red),
                              ),
                            ),
                          ),
                        );
                      })
                  ),
                  SizedBox(height: screensize.height * 0.03,),
                  Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.02,right: screensize.width * 0.02),
                    child: Obx(() {
                      return Row(
                        children: [
                          Transform.scale(
                            scale: 0.9,
                            child: CupertinoSwitch(
                              value: controller.isAgreed.value,
                              onChanged: (value) {
                                controller.toggleAgreement(value);
                              },
                              activeColor: Colorstheam.orange,
                            ),
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              "I agree to the Terms & Privacy Policy and Cookies",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "GoogleSans",
                                  color: Colorstheam.black
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                  Padding(
                      padding: EdgeInsets.only(
                        top: screensize.height * 0.03,
                        left: screensize.width * 0.03,
                        right: screensize.width * 0.03,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          if (!controller.isAgreed.value) return;
                          HapticFeedback.lightImpact();
                          controller.isSubmitted.value = true;

                          if (!controller.formKey.currentState!.validate()) return;
                          if (controller.isLoading.value) return;
                          final input = controller.inputController.text.trim();
                          Get.toNamed(
                            Routes.CREATEACCOTP,
                            arguments: {
                              "value": controller.inputController.text.trim(),
                              "isPhone": controller.isPhoneInput.value,
                              "countryCode": controller.selectedCountryCode.value,
                              "countryFlag": controller.selectedCountryCodeCode.value,
                            },
                          );
                        },
                        child: Obx(() => Align(
                          alignment: Alignment.center,
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            height: 50,
                            width: controller.isLoading.value
                                ? 50
                                : MediaQuery.of(context).size.width,

                            decoration: BoxDecoration(
                              color: controller.isAgreed.value
                                  ? Colorstheam.orange
                                  : Colors.grey.shade400,

                              borderRadius: BorderRadius.circular(
                                controller.isLoading.value ? 25 : 8,
                              ),
                            ),

                            transform: Matrix4.identity()
                              ..scale(controller.isLoading.value ? 0.95 : 1.0),

                            child: Center(
                              child: AnimatedSwitcher(
                                duration: Duration(milliseconds: 300),
                                child: controller.isLoading.value
                                    ? SizedBox(
                                  key: ValueKey("loading"),
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                    : controller.isSuccess.value
                                    ? Icon(
                                  Icons.check,
                                  key: ValueKey("success"),
                                  color: Colors.white,
                                )
                                    : Text(
                                  "Create an Account",
                                  key: ValueKey("text"),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: "GoogleSans",
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )),
                      )
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: screensize.width * 0.06,top: screensize.height * 0.02),
                    child: Row(
                      children: <Widget>[
                        Container(
                          height: 1,
                          width: 159,
                          color: Colorstheam.lightgrey,
                        ),
                        SizedBox(width: screensize.width * 0.02,),
                        Text(
                          "Or",
                          style: TextStyle(
                              fontFamily: "GoogleSans",
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              color: Colorstheam.darkgrey
                          ),
                        ),
                        SizedBox(width: screensize.width * 0.02,),
                        Container(
                          height: 1,
                          width: 159,
                          color: Colorstheam.lightgrey,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(left: screensize.width * 0.32),
                        child: Container(
                          height: 60,
                          width: 60,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: Colorstheam.lightgrey
                              ),
                              borderRadius: BorderRadius.all(Radius.circular(8))
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colorstheam.white,
                            child: SvgPicture.asset(
                              "asset/svg/google.svg",
                              width: 30,
                              height: 30,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: screensize.width * 0.07,),
                      Padding(
                        padding: EdgeInsets.only(right: screensize.width * 0.18),
                        child: Container(
                          height: 60,
                          width: 60,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: Colorstheam.lightgrey
                              ),
                              borderRadius: BorderRadius.all(Radius.circular(8))
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colorstheam.white,
                            child: SvgPicture.asset(
                              "asset/svg/apple.svg",
                              width: 30,
                              height: 30,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: screensize.height * 0.02,left: screensize.width * 0.25),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account?",
                          style: TextStyle(
                              color: Colorstheam.black,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: "GoogleSans"
                          ),
                          children: [
                            TextSpan(
                              text: "Log In",
                              style: TextStyle(
                                  color: Colorstheam.orange,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                  fontFamily: "GoogleSans"
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.offAllNamed(Routes.LOGIN);
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
      ),
    );
  }
}
