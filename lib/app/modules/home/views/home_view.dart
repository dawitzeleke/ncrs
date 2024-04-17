// ignore_for_file: must_be_immutable


import 'package:ecis/app/common/appbar/customappbar.dart';


import 'package:ecis/app/modules/create_report/views/widget/types_grid_view.dart';


import 'package:ecis/app/modules/home/views/widget/date_group.dart';


import 'package:ecis/app/routes/app_pages.dart';


import 'package:ecis/config/themes/app_theme.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


import 'package:google_fonts/google_fonts.dart';


import '../controllers/home_controller.dart';


class HomeView extends StatefulWidget {

  const HomeView({super.key});


  @override

  State<HomeView> createState() => _HomeViewState();

}


class _HomeViewState extends State<HomeView> {

  late HomeController controller;


  @override

  void initState() {

    controller = Get.put(HomeController());


    super.initState();

  }


  @override

  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: CustomColors.white,


      appBar: CustomAppBar(

        title: 'Welcome'.tr,

        title2: "ECIS".tr,

        logo: null,

        showActions: true,

        actionIcon: const Icon(

          Icons.language,

          color: CustomColors.primery,

        ),

        routeName: () {

          Get.toNamed(Routes.LANGUAGE);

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
              DateGroup(
                controller: controller,
              ),

            ],

          ),

        ),

      ),


      floatingActionButton: buildCustomFAB(context), // Add custom FAB

    );

  }


  Widget buildCustomFAB(BuildContext context) {

    const Color backgroundColor = CustomColors.primery;


    onPressed() =>

        Get.to(const GridViewCardExample()); // Replace with desired action


    return FloatingActionButton.extended(

      backgroundColor: backgroundColor,

      onPressed: onPressed,

      label: Text(

        'Create Report'.tr,

        style: GoogleFonts.poppins(

            fontWeight: FontWeight.w300,

            fontSize: CustomSizes.font_12 * 1.1,

            letterSpacing: 1.1,

            color: CustomColors.secondary),

      ),

      icon: const Icon(

        Icons.add,

        color: CustomColors.secondary,

      ),

    );

  }

}

