// ignore_for_file: must_be_immutable

import 'package:ecis/app/common/appbar/customappbar.dart';
import 'package:ecis/app/modules/create_report/views/widget/types_grid_view.dart';
import 'package:ecis/app/modules/home/views/widget/date_group.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.white,
      appBar: CustomAppBar(
        title: 'Welcome',
        title2: "ECIS",
        logo: null,
        showActions: true,
        actionIcon: const Icon(
          Icons.language,
          color: CustomColors.primery,
        ),
        routeName: () {
          //    Get.toNamed(Routes.LANGUAGE);
        },
        showLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: CustomSizes.hSize6 * 0.8,
          ),
          child: Column(
            children: [
              SizedBox(height: CustomSizes.vSize4 * 0.6),
              const DateGroup(),
            ],
          ),
        ),
      ),
      floatingActionButton: buildCustomFAB(context), // Add custom FAB
    );
  }

  List<String> texts = [
    'Power related corruptions',
    'Bribery related corruptions',
    'Committed treason related corruptions',
    'Forged document related corruptions',
    'Forged document related corruptions',
    'Other crimes of corruption'
  ];

  Widget buildCustomFAB(BuildContext context) {
    // Define your customization options here
    const Color backgroundColor =
        CustomColors.primery; // Replace with desired color
    const IconData iconData = Icons.add; // Replace with desired icon
    onPressed() => Get.to(GridViewCardExample(
          cardTexts: texts,
        )); // Replace with desired action

    return FloatingActionButton(
      backgroundColor: backgroundColor,
      onPressed: onPressed,
      child: const Icon(
        iconData,
        color: CustomColors.secondary,
      ),
    );
  }
}
