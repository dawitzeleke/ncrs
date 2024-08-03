import 'package:dotted_line/dotted_line.dart';
import 'package:ecis/app/modules/remove_account/views/remove_account_view.dart';

import 'package:ecis/app/routes/app_pages.dart';

import 'package:ecis/config/themes/app_theme.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../controllers/account_controller.dart';

class AccountView extends GetView<AccountController> {
  const AccountView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Container(
        padding: const EdgeInsets.only(left: 16, top: 25, right: 16),
        child: ListView(
          children: [
            ///HEADER TEXTS

            buildDialogHeader(context),

            SizedBox(
              height: CustomSizes.mp_v_2,
            ),

            const DottedLine(
              dashColor: Colors.grey,
            ),

            SizedBox(
              height: CustomSizes.mp_v_2,
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  //    Get.toNamed(Routes.JOB_NOTIFICATION);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: InkWell(
                    onTap: () {
                      Get.toNamed(Routes.CHANGE_PASSWORD);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Change Passowrd".tr,
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w200,
                              fontSize: CustomSizes.font_12,
                              letterSpacing: 1.1,
                              color: CustomColors.black),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: InkWell(
                    onTap: () async {
                      Get.dialog(RemoveAccountView());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Remove Acccount".tr,
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w200,
                              fontSize: CustomSizes.font_12,
                              letterSpacing: 1.1,
                              color: CustomColors.black),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: CustomSizes.mp_v_2,
            ),
          ],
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
            Get.toNamed(Routes.LANGUAGE);
          }),
        ),
      ],

      title: Text(
        "Account".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),

      leadingWidth: 15.w,
    );
  }

  buildDialogHeader(context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Account".tr,
                style: GoogleFonts.sigmarOne(
                    fontWeight: FontWeight.w500,
                    fontSize: CustomSizes.font_12 * 1.1,
                    letterSpacing: 1.1,
                    color: CustomColors.primery),
              ),
              IconButton(
                onPressed: () {
                  ///CLOSE DIALOG

                  Navigator.pop(context); // Close the dialog
                },
                icon: Icon(
                  Icons.settings,
                  size: CustomSizes.icon_size_6,
                  color: CustomColors.black,
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              right: CustomSizes.mp_w_4,
            ),
            child: Text(
              "Manage your Account".tr,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: CustomSizes.font_12 * 1.1,
                  letterSpacing: 1.1,
                  color: CustomColors.black),
            ),
          ),
        ],
      ),
    );
  }

  Row buildNotificationOptionRow(String title, isActive) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w300,
              fontSize: CustomSizes.font_12 * 1.1,
              letterSpacing: 1.1,
              color: CustomColors.primery),
        ),
        GestureDetector(
          child: Transform.scale(
              scale: 0.9,
              child: Switch(
                activeColor: CustomColors.primery,
                value: isActive,
                onChanged: (bool val) {
                  // if (isActive) {

                  //   controller.isActive(false);

                  // } else {

                  //   controller.isActive(true);

                  // }
                },
              )),
        )
      ],
    );
  }

  GestureDetector buildAccountOptionRow(BuildContext context, String title) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: CustomSizes.font_12 * 1.1,
                  letterSpacing: 1.1,
                  color: CustomColors.primery),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: CustomColors.primery,
            ),
          ],
        ),
      ),
    );
  }
}
