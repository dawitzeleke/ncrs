import 'package:ecis/app/modules/home/views/home_view.dart';
import 'package:ecis/app/modules/notification/views/notification_view.dart';
import 'package:ecis/app/modules/setting/views/setting_view.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class MainPageController extends GetxController {
  List<Widget> pages = [
    const HomeView(),
    const NotificationView(),
    const SettingView(),
  ];

  final count = 0.obs;

  RxInt selectedViewIndex = 0.obs;
  void changeBottomPage(int i) {
    selectedViewIndex(i);
  }

  /// FOR CHECKING WHEN USER TAPS BACK TWICE TO EXIT APP
  DateTime? currentBackPressTime;

  changescreen(var i) {
    selectedViewIndex.value = i;
  }
}
