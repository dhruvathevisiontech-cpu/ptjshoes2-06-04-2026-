import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/editaddress/controller/editaddresscontroller.dart';

import '../../../../colors/colortheam.dart';
import '../../../routes/app_pages.dart';

class Editaddressview extends GetView<Editaddresscontroller> {
  const Editaddressview({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Size screensize = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Get.offNamed(Routes.ADD_ADDRESS);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0, // 🔥 IMPORTANT
          surfaceTintColor: Colors.transparent, // 🔥 IMPORTANT
          leading: IconButton(
              onPressed: (){
                Get.offNamed(Routes.ADD_ADDRESS);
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
        body: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Home/Office/Flat Name",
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
                      child: TextFormField(
                        controller: controller.homeController,
                        validator: controller.validateHome,
                        cursorColor: Colorstheam.black,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter your home/office/flat name",
                            hintStyle: TextStyle(
                                color: Colorstheam.lightgrey,
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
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
                      )
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Street",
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
                      child: TextFormField(
                        controller: controller.streetController,
                        validator: controller.validateStreet,
                        cursorColor: Colorstheam.black,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter your street name",
                            hintStyle: TextStyle(
                                color: Colorstheam.lightgrey,
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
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
                      )
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Near Area",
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
                      child: TextFormField(
                        controller: controller.nearAreaController,
                        validator: controller.validateNearArea,
                        autovalidateMode: AutovalidateMode.disabled,
                        cursorColor: Colorstheam.black,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter your near area",
                            hintStyle: TextStyle(
                                color: Colorstheam.lightgrey,
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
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
                      )
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "City",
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
                      child: TextFormField(
                        controller: controller.cityController,
                        validator: controller.validateCity,
                        autovalidateMode: AutovalidateMode.disabled,
                        cursorColor: Colorstheam.black,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter city",
                            hintStyle: TextStyle(
                                color: Colorstheam.lightgrey,
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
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
                      )
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "State",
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
                      child: TextFormField(
                        controller: controller.stateController,
                        validator: controller.validateState,
                        autovalidateMode: AutovalidateMode.disabled,
                        cursorColor: Colorstheam.black,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter state",
                            hintStyle: TextStyle(
                                color: Colorstheam.lightgrey,
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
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
                      )
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Country",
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
                  padding: EdgeInsets.only(
                    left: screensize.width * 0.03,
                    top: screensize.height * 0.01,
                    right: screensize.width * 0.03,
                  ),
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
                    child: TextFormField(
                      readOnly: true,
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          showPhoneCode: false,
                          onSelect: (Country country) {
                            controller.selectedCountry.value = country.countryCode;

                            // ✅ This updates UI automatically (no Obx needed)
                            controller.countryController.text =
                            "${country.name} (${country.countryCode})";
                          },
                        );
                      },

                      controller: controller.countryController,

                      validator: (value) {
                        if (controller.selectedCountry.value.isEmpty) {
                          return "Select country";
                        }
                        return null;
                      },

                      cursorColor: Colorstheam.black,

                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: Colorstheam.black,
                        fontFamily: "GoogleSans",
                      ),
                      decoration: InputDecoration(
                        hintText: "Select country",
                        hintStyle: TextStyle(
                            color: Colorstheam.lightgrey,
                            fontSize: 16.sp,
                            fontFamily: "GoogleSans",
                            fontWeight: FontWeight.w400
                        ),
                        suffixIcon: Icon(Icons.arrow_drop_down),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(7),
                          borderSide: BorderSide(
                              color: Colorstheam.grey
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(7),
                          borderSide: BorderSide(
                              color: Colorstheam.grey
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
                        fillColor: Colorstheam.white,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: screensize.width * 0.04,top: screensize.height * 0.02),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Zipcode",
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
                      child: TextFormField(
                        controller: controller.zipController,
                        validator: controller.validateZip,
                        autovalidateMode: AutovalidateMode.disabled,
                        keyboardType: TextInputType.number,
                        cursorColor: Colorstheam.black,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colorstheam.black,
                          fontFamily: "GoogleSans",
                        ),
                        decoration: InputDecoration(
                            hintText: "Enter state",
                            hintStyle: TextStyle(
                                color: Colorstheam.lightgrey,
                                fontSize: 16.sp,
                                fontFamily: "GoogleSans",
                                fontWeight: FontWeight.w400
                            ),
                            prefixIconConstraints: BoxConstraints(
                              minWidth: 0,
                              minHeight: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: BorderSide(
                                  color: Colorstheam.grey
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
                      )
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(
                      top: screensize.height * 0.02,
                      left: screensize.width * 0.03,
                      right: screensize.width * 0.03,
                    ),
                    child: GestureDetector(
                      onTap: (){
                        controller.submitForm();
                      },
                      child: Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colorstheam.orange, // ✅ GREY WHEN SOLD OUT
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Save and Proceed",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    )
                ),
                SizedBox(height: screensize.height * 0.02,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}