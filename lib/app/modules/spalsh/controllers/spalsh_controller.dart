// ignore_for_file: unnecessary_null_comparison

import 'package:ecis/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final String copywrite = "ECIS 2024. All rights reserved".tr;
  String get appcastURL => '';

  @override
  void onInit() {
    super.onInit();
    showSplash();
  }

  void showSplash() async {
    Future.delayed(const Duration(seconds: 2), () {
      Get.toNamed(Routes.LOGIN);
      // Get.toNamed(
      //   Routes.ONBORDING,
      // );
    });
  }
}
