import 'package:ecis/app/common/appbar/customappbar.dart';


import 'package:ecis/app/common/empty_widget.dart';


import 'package:ecis/config/themes/app_theme.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


import 'package:google_fonts/google_fonts.dart';


import 'package:sizer/sizer.dart';


import '../controllers/notification_controller.dart';


class NotificationView extends GetView<NotificationController> {

  const NotificationView({super.key});


  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: const CustomAppBar(

        title: 'My',

        title2: 'Notification',

        showActions: false,

        showLeading: false,

      ),

      backgroundColor: CustomColors.white,

      body: Padding(

        padding: const EdgeInsets.all(12.0),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            SizedBox(

              height: 3.h,

            ),

            EmpityWidget(title: "No Notification Found"),

          ],

        ),

      ),

    );

  }


  buildName(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.all(12.0),

      child: Row(

        children: [

          Text(

            'My',

            style: GoogleFonts.poppins(

                fontSize: CustomSizes.font_16, color: CustomColors.primery),

          ),

          SizedBox(

            width: 1.w,

          ),

          Text(

            'Notifications',

            style: GoogleFonts.poppins(

                fontSize: CustomSizes.font_16, color: CustomColors.grey),

          ),

        ],

      ),

    );

  }

}

