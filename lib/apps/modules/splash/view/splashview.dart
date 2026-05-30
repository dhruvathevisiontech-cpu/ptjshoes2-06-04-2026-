// ignore_for_file: prefer_const_constructors_in_immutables


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/splash/controller/splashcontroller.dart';
import 'package:ptjarena/colors/colortheam.dart';

class SplashView extends GetView<SplashController> {
  SplashView({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("asset/image/bgimage.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
          backgroundColor: Colors.transparent,
          key: scaffoldKey,
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: screensize.height * 0.27),
                Center(
                  child: ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colorstheam.orange,
                        Colorstheam.yellow
                      ],
                    ).createShader(bounds),
                    child: Text(
                      'WELCOME',
                      style: TextStyle(
                        fontFamily: 'Headline',
                        fontSize: 100.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                        height: 1,
                      ),
                    ),
                  )
                ),
                Transform.translate(
                  offset: Offset(0, -15), // 👈 move UP
                  child: Text(
                    "To PTJ Where Your Journey Begins".toUpperCase(),
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colorstheam.white,
                      height: 1,
                    ),
                  ),
                ),
                SizedBox(height: screensize.height * 0.05),
                SvgPicture.asset(
                  'asset/svg/ptjlogo.svg',
                  width: 100,
                  height: 100,
                ),
                SizedBox(height: screensize.height * 0.05),
                SvgPicture.asset(
                  'asset/svg/footballcartoon.svg',
                  width: 216,
                  height: 232,
                )
              ],
            ),
          )
      ),
    );
  }
}
