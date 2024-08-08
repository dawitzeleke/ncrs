import 'package:ecis/app/common/app_toasts.dart';
import 'package:ecis/app/modules/signup/controllers/signup_controller.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:sizer/sizer.dart';

class OtpScreen extends GetView<SignupController> {
  final String phone;

  const OtpScreen({Key? key, required this.phone});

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
                CircleAvatar(
                  radius: 50.0, // increase the radius to make the circle larger

                  backgroundColor: CustomColors.primery.withOpacity(0.1),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4.0),
                    child: Image.asset(
                      width: 25.h,
                      height: 25.h,
                      Assets.images.logo.path,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text("Verification".tr, style: GoogleFonts.poppins()),
                const SizedBox(height: 10),
                Text(
                    textAlign: TextAlign.center,
                    "Enter the OTP that is  sent to your phone number".tr,
                    style: GoogleFonts.poppins()),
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
                SizedBox(
                    width: double.infinity,
                    child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              CustomColors.primery,
                              CustomColors.primery,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: ElevatedButton(
                            onPressed: () {
                              if (controller.otp.value != "") {
                                controller.verification(phone);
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
                              () => controller.verificationOtp.value == true
                                  ? const CircularProgressIndicator(
                                      color: Colors.white)
                                  : Text('Insert Otp'.tr,
                                      style: GoogleFonts.poppins(
                                          color: CustomColors.secondary)),
                            )))),
                const SizedBox(height: 20),
                Text("Didn't receive any code?".tr,
                    style: GoogleFonts.poppins()),
                const SizedBox(height: 15),
                GestureDetector(
                    onTap: () {
                      controller.resendOtp(phone);
                    },
                    child: Obx(
                      () => controller.resendOtpStarted.value == true
                          ? const CircularProgressIndicator(
                              color: CustomColors.primery)
                          : Text("Resend New Code".tr,
                              style: GoogleFonts.poppins(
                                  color: CustomColors.primery)),
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
