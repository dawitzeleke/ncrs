// ignore_for_file: unnecessary_null_comparison


import 'package:ecis/app/routes/app_pages.dart';


import 'package:ecis/config/utils/constants.dart';


import 'package:get/get.dart';


import 'package:shared_preferences/shared_preferences.dart';


class SplashController extends GetxController {

  final String copywrite = "NCRS 2024. All rights reserved".tr;


  String get appcastURL => '';


  @override

  void onInit() {

    super.onInit();


    checkifSignedin();

  }


  void checkifSignedin() async {

    final prefs = await SharedPreferences.getInstance();


    if (prefs.getString(Constants.userAccessTokenKey) != null) {

      var acc = prefs.getString(Constants.userAccessTokenKey);


      print(acc);


      final verifyEmail = prefs.getString(Constants.verifyEmail);


      if (acc == null && verifyEmail == null) {

        Future.delayed(const Duration(seconds: 1), () {

          Get.toNamed(Routes.LOGIN);

        });

      } else {

        Future.delayed(const Duration(seconds: 1), () {

          Get.toNamed(Routes.MAIN_PAGE);

        });

      }

    } else {

      Future.delayed(const Duration(seconds: 1), () {

        Get.toNamed(Routes.LOGIN);

      });

    }

  }

}

