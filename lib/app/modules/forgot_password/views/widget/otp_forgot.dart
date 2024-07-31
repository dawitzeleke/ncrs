import 'package:ecis/app/common/app_toasts.dart';
import 'package:ecis/app/common/form/password_input.dart';
import 'package:ecis/app/modules/forgot_password/controllers/forgot_password_controller.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:pinput/pinput.dart';

import 'package:sizer/sizer.dart';

class OtpScreenForgot extends GetView<ForgotPasswordController> {
  OtpScreenForgot({Key? key, required this.phone});

  final String phone;
  final ForgotPasswordController controller =
      Get.put(ForgotPasswordController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 30),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back),
                  ),
                ),
                // CircleAvatar(
                //   radius: 50.0, // increase the radius to make the circle larger

                //   backgroundColor: CustomColors.primery.withOpacity(0.1),

                //   child: ClipRRect(
                //     borderRadius: BorderRadius.circular(4.0),
                //     child: Image.asset(
                //       AppAssets.logo,
                //       fit: BoxFit.contain,
                //     ),
                //   ),
                // ),
                const SizedBox(height: 20),
                Text(
                  "Verification".tr,
                  style: GoogleFonts.robotoSerif(
                    color: CustomColors.primery,
                    fontSize: CustomSizes.font_12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                    textAlign: TextAlign.center,
                    "Enter the OTP that is  sent to your phone number".tr,
                    style: GoogleFonts.robotoSerif()),
                const SizedBox(height: 20),
                Pinput(
                  length: 6,
                  showCursor: true,
                  defaultPinTheme: PinTheme(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: CustomColors.primery),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onCompleted: (value) {
                    controller.otp.value = value;
                  },
                ),
                const SizedBox(height: 25),
                buildpininputNew(),
                SizedBox(height: 2.h),
                buildpininputconfirm(),
                const SizedBox(height: 25),
                SizedBox(
                    width: double.infinity,
                    child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              CustomColors.primery,
                              CustomColors.primery
                            ],
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: ElevatedButton(
                            onPressed: () {
                              if (controller.otp.value != "") {
                                controller.resetPassword(phone);
                              } else {
                                AppToasts.showError("please Enter OTP".tr);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: EdgeInsets.symmetric(vertical: 2.3.h),
                            ),
                            child: Obx(
                              () => controller.isresetStarted.value == true
                                  ? const CircularProgressIndicator(
                                      color: Colors.white)
                                  : Text(
                                      'Change Password'.tr,
                                      style: GoogleFonts.robotoSerif(
                                        color: CustomColors.white,
                                        fontSize: CustomSizes.font_12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            )))),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  buildpininputNew() {
    return Passwordinput(
      hint: 'New Password'.tr,
      maxLength: 8,
      isPassword: true,
      onChanged: (value) {},
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        return null;
      },
      controller: controller.passwordController,
      autofocus: false,
    );
  }

  buildpininputconfirm() {
    return Passwordinput(
      hint: 'Confirm Password'.tr,
      maxLength: 8,
      isPassword: true,
      onChanged: (value) {},
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        return null;
      },
      controller: controller.passwordConfirmController,
      autofocus: false,
    );
  }
}
