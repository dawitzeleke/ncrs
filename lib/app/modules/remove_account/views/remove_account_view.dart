import 'package:ecis/app/common/dropdown/appdropdown.dart';

import 'package:ecis/config/themes/app_theme.dart';

import 'package:ecis/gen/assets.gen.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../controllers/remove_account_controller.dart';

class RemoveAccountView extends GetView<RemoveAccountController> {
  RemoveAccountView({Key? key}) : super(key: key);

  final RemoveAccountController controller = Get.put(RemoveAccountController());

  @override
  Widget build(BuildContext context) {
    return Dialog(
        backgroundColor: Colors.transparent,
        child: ClipRect(
          child: Center(
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              margin: const EdgeInsets.symmetric(horizontal: 15),
              height: 55.h,
              decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: const Offset(1, 1),
                      spreadRadius: 5,
                      blurRadius: 10,
                      color: Colors.grey.withOpacity(0.9),
                    ),
                  ],
                  borderRadius: const BorderRadius.all(Radius.circular(15))),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 19.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius:
                          50.0, // increase the radius to make the circle larger

                      backgroundColor: CustomColors.primery.withOpacity(0.1),

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4.0),
                        child: Image.asset(
                          Assets.images.logo.path,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(
                        "Remove Account".tr,
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: CustomColors.primery,
                            fontWeight: FontWeight.w900),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'Select the reason for deleting your account'.tr,
                      style: GoogleFonts.poppins(color: CustomColors.primery),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 2.h),
                    SizedBox(
                      height: 10.h, // Set the height as needed

                      child: Column(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: AppDropdown(
                                hint: controller.selectedValue.value,
                                value: controller.selectedValue.value,
                                items: controller.items,
                                onChanged: (
                                  value,
                                ) {
                                  controller.selectedValueId.value =
                                      value.toString();
                                },
                              )),
                          SizedBox(
                            height: controller.showTextField.value ? 1.h : 0.h,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context); // Close the dialog
                          },
                          child: Container(
                              alignment: Alignment.center,
                              margin: const EdgeInsets.symmetric(vertical: 5),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              height: 4.h,
                              width: 30.w,
                              decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      CustomColors.primery,
                                      CustomColors.primery,
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(22))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Cancel".tr,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              )),
                        ),
                        SizedBox(
                          width: 2.w,
                        ),
                        GestureDetector(
                          onTap: () {
                            //   controller.removeAccount(context);

                            Navigator.pop(context); // Close the dialog
                          },
                          child: Container(
                              alignment: Alignment.center,
                              margin: const EdgeInsets.symmetric(vertical: 5),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              height: 4.h,
                              width: 30.w,
                              decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.red, Colors.red],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(22))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "ok".tr,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
