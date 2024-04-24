import 'package:ecis/app/common/appbar/customappbar.dart';

import 'package:ecis/app/common/form/password_input.dart';

import 'package:ecis/config/themes/app_theme.dart';

import 'package:ecis/config/utils/pages_util.dart';

import 'package:ecis/gen/assets.gen.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:sizer/sizer.dart';

import '../controllers/change_password_controller.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        routeName: null,
        title: 'Change Pin'.tr,
        title2: '',
      ),
      body: buildChangepin(),
    );
  }

  buildChangepin() {
    return Stack(
      alignment: Alignment.center, // Aligns the children in the center

      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 180.w,
              width: 50.w,
              color: Colors.transparent,
              child: Align(
                alignment: Alignment.topRight,
                child: Image.asset(
                  Assets.images.logo.path,

                  fit: BoxFit
                      .contain, // Fits the image within the available space
                ),
              ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: 60.h,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: CustomColors.secondary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.0),
                topRight: Radius.circular(30.0),
              ),
            ),
            padding: EdgeInsets.symmetric(
              vertical: 5.h,
              horizontal: 5.w,
            ),
            child: SingleChildScrollView(
              child: Form(
                key: controller.updatePasswordKey,
                child: Column(
                  children: [
                    Text(
                      "Change Password".tr,
                      style: TextStyle(
                        color: CustomColors.primery,
                        fontWeight: FontWeight.w800,
                        fontSize: 20.sp,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      "Please enter your old Password and a new Password".tr,
                      style: TextStyle(
                        color: CustomColors.primery,
                        fontWeight: FontWeight.w500,
                        fontSize: 8.sp,
                      ),
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 5.h),
                    buildpininputold(),
                    SizedBox(height: 2.h),
                    buildpininputNew(),
                    SizedBox(height: 2.h),
                    buildpininputconfirm(),
                    SizedBox(height: 2.h),
                    GestureDetector(
                        onTap: () {
                          // controller.checkupdate();
                        },
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: CustomColors.primery,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 2.h * 0.9),
                          child: Center(
                            child: Text(
                              "Update Password".tr,
                              style: TextStyle(
                                color: CustomColors.secondary,
                                fontWeight: FontWeight.w500,
                                fontSize: 11.sp,
                              ),
                            ),
                          ),
                        )),
                    SizedBox(height: 4.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  buildpininputold() {
    return Passwordinput(
      hint: 'Old Password'.tr,

      maxLength: 8,

      // moreInstructions: const [

      //   "Maximum  12 digits",

      //   "Only Numbers, letter and special characters",

      // ],

      isPassword: true,

      onChanged: (value) {
        // Validate password on type

        bool isValid = PagesUtil.validatePassword(value);

        // controller.isPasswordValid.value = isValid;

        // Check if the password is valid and display the appropriate text
      },

      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        // if (!controller.isPasswordValid.value) {

        //   return 'Password must be 8 length'.tr;

        // }

        return null;
      },

      controller: controller.oldPasswordController,

      autofocus: false,
    );
  }

  buildpininputNew() {
    return Passwordinput(
      hint: 'New Password'.tr,

      maxLength: 8,

      // moreInstructions: const [

      //   "Maximum  12 digits",

      //   "Only Numbers, letter and special characters",

      // ],

      isPassword: true,

      onChanged: (value) {
        // Validate password on type

        bool isValid = PagesUtil.validatePassword(value);

        // controller.isPasswordValid.value = isValid;

        // Check if the password is valid and display the appropriate text
      },

      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        // if (!controller.isPasswordValid.value) {

        //   return 'Password must be 8 length'.tr;

        // }

        return null;
      },

      controller: controller.newPasswordController,

      autofocus: false,
    );
  }

  buildpininputconfirm() {
    return Passwordinput(
      hint: 'Confirm Password'.tr,

      maxLength: 8,

      // moreInstructions: const [

      //   "Maximum  12 digits",

      //   "Only Numbers, letter and special characters",

      // ],

      isPassword: true,

      onChanged: (value) {
        // Validate password on type

        bool isValid = PagesUtil.validatePassword(value);

        // controller.isPasswordValid.value = isValid;

        // Check if the password is valid and display the appropriate text
      },

      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        // if (!controller.isPasswordValid.value) {

        //   return 'Password must be 8 length'.tr;

        // }

        return null;
      },

      controller: controller.confirmnewPasswordController,

      autofocus: false,
    );
  }
}
