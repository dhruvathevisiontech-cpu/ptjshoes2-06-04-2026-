// ignore_for_file: unused_local_variable, constant_identifier_names, non_constant_identifier_names
import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/add_address/bindings/add_addressbinding.dart';
import 'package:ptjarena/apps/modules/add_address/view/add_addressview.dart';
import 'package:ptjarena/apps/modules/createaccotp/bindings/createaccotpbinding.dart';
import 'package:ptjarena/apps/modules/createaccotp/view/createaccotpview.dart';
import 'package:ptjarena/apps/modules/createaccount/bindings/createaccbinding.dart';
import 'package:ptjarena/apps/modules/createaccount/view/createaccview.dart';
import 'package:ptjarena/apps/modules/editaddress/bindings/editaddressbinding.dart';
import 'package:ptjarena/apps/modules/editaddress/view/editaddressview.dart';
import 'package:ptjarena/apps/modules/forgotpassotp/bindings/forgotpassotpbinding.dart';
import 'package:ptjarena/apps/modules/forgotpassotp/view/forgotpassotpview.dart';
import 'package:ptjarena/apps/modules/forgotpassword/bindings/forgotpassbinding.dart';
import 'package:ptjarena/apps/modules/forgotpassword/view/forgotpassview.dart';
import 'package:ptjarena/apps/modules/login/bindings/loginbinding.dart';
import 'package:ptjarena/apps/modules/login/view/loginview.dart';
import 'package:ptjarena/apps/modules/loginotp/bindings/loginotpbinding.dart';
import 'package:ptjarena/apps/modules/loginotp/view/loginotpview.dart';
import 'package:ptjarena/apps/modules/onboarding/bindings/onboardingbinding.dart';
import 'package:ptjarena/apps/modules/onboarding/view/onboardingview.dart';
import 'package:ptjarena/apps/modules/proceedtopay/bindings/proceedbinding.dart';
import 'package:ptjarena/apps/modules/proceedtopay/view/proceedview.dart';
import 'package:ptjarena/apps/modules/productdetails/bindings/productdetailsbinding.dart';
import 'package:ptjarena/apps/modules/productdetails/controller/productdetailscontroller.dart';
import 'package:ptjarena/apps/modules/productdetails/view/productdetailsview.dart';
import 'package:ptjarena/apps/modules/productlist/bindings/productlistbinding.dart';
import 'package:ptjarena/apps/modules/productlist/view/productlistview.dart';
import 'package:ptjarena/apps/modules/resetpassword/bindings/resetpassbinding.dart';
import 'package:ptjarena/apps/modules/resetpassword/controller/resetpasscontroller.dart';
import 'package:ptjarena/apps/modules/resetpassword/view/resetpassview.dart';
import 'package:ptjarena/apps/modules/saveaddress/bindings/saveaddressbinding.dart';
import 'package:ptjarena/apps/modules/saveaddress/view/saveaddressview.dart';
import 'package:ptjarena/apps/modules/splash/bindings/splashbinding.dart';
import 'package:ptjarena/apps/modules/splash/view/splashview.dart';
import 'package:ptjarena/apps/modules/viewcart/bindings/viewcartbinding.dart';
import 'package:ptjarena/apps/modules/viewcart/view/viewcartview.dart';

import '../modules/bottomnavigation/bindings/bottomnavigationbinding.dart';
import '../modules/bottomnavigation/view/bottomnavigationview.dart';


part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;
  static final routes = [
    GetPage(
        name: _Paths.SPLASH,
        page: () => SplashView(),
        binding: SplashBinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.ONBOARDING,
        page: () => Onboardingview(),
        binding: Onboardingbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.CREATEACCOUNT,
        page: () => CreateAccview(),
        binding: CreateAccbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.LOGIN,
        page: () => LoginView(),
        binding: LoginBinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.LOGINOTP,
        page: () => Loginotpview(),
        binding: Loginotpbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.CREATEACCOTP,
        page: () {
          print("✅ Registered route: ${_Paths.CREATEACCOTP}");
          return Createaccotpview();
        },
        binding: Createaccotpbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.FORGOTPASS,
        page: () => Forgotpassview(),
        binding: Forgotpassbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.FORGOTPASSOTP,
        page: () => Forgotpassotpview(),
        binding: Forgotpassotpbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.RESETPASS,
        page: () => Resetpassview(),
        binding: Resetpassbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.PRODUCTLIST,
        page: () => Productlistview(),
        binding: Productlistbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.BOTTOMNAV,
        page: () => BottomNavView(),
        binding: BottomNavBinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.PRODUCTDETAILS,
        page: () => Productdetailsview(),
        binding: Productdetailsbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.VIEWCART,
        page: () => Viewcartview(),
        binding: Viewcartbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.ADD_ADDRESS,
        page: () => AddAddressview(),
        binding: AddAddressbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.SAVEADDRESS,
        page: () => Saveaddressview(),
        binding: Saveaddressbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.EDITADDRESS,
        page: () => Editaddressview(),
        binding: Editaddressbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
    GetPage(
        name: _Paths.PROCEEDTOPAY,
        page: () => Proceedview(),
        binding: Proceedbinding(),
        transition: Transition.noTransition,
        curve: Curves.elasticIn
    ),
  ];
}
