import 'package:ecis/config/themes/app_theme.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


import 'package:google_fonts/google_fonts.dart';


import 'package:sizer/sizer.dart';


import '../controllers/terms_and_conditions_controller.dart';


class TermsAndConditionsView extends GetView<TermsAndConditionsController> {

  const TermsAndConditionsView({super.key});


  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: buildAppBar(),

      body: const Center(

        child: Text(

          "",

          style: TextStyle(fontSize: 20),

        ),

      ),

    );

  }


  AppBar buildAppBar() {

    return AppBar(

      backgroundColor: CustomColors.white,


      elevation: 0,


      //automaticallyImplyLeading: false,


      leading: IconButton(

        icon: Icon(

          Icons.arrow_back,

          size: CustomSizes.icon_size_6,

          color: CustomColors.primery,

        ),

        onPressed: (() {

          Get.back();

        }),

      ),


      centerTitle: true,


      actions: [

        IconButton(

          icon: Icon(

            Icons.language,

            size: CustomSizes.icon_size_6,

            color: CustomColors.primery,

          ),

          onPressed: (() {

            // Get.toNamed(Routes.LANGUAGE);

          }),

        ),

      ],


      title: Text(

        "Terms And Conditions".tr,

        style: GoogleFonts.poppins(

          color: CustomColors.grey,

          fontSize: CustomSizes.font_14,

        ),

      ),


      leadingWidth: 15.w,

    );

  }

}

