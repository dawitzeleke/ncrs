import 'package:ecis/app/common/form/password_input.dart';
import 'package:ecis/app/common/form/phone_number_input.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/config/utils/pages_util.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        padding: const EdgeInsets.only(bottom: 30),
        child: Column(
          children: <Widget>[
            const HeaderContainer(),
            Expanded(
              flex: 1,
              child: Container(
                margin: const EdgeInsets.only(left: 20, right: 20, top: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: <Widget>[
                    buildPhonenumber(),
                    buildpininput(),
                    buildConfirmpininput(),
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password?".tr,
                        style: GoogleFonts.robotoSerif(
                          color: CustomColors.primery,
                          fontSize: CustomSizes.font_12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 3.h,
                    ),
                    button(),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.LOGIN);
                      },
                      child: RichText(
                        text: TextSpan(children: [
                          TextSpan(
                            text: "Already have an account ?".tr,
                            style: GoogleFonts.robotoSerif(
                              color: CustomColors.black,
                              fontSize: CustomSizes.font_12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: "Sign in".tr,
                            style: GoogleFonts.robotoSerif(
                              color: CustomColors.primery,
                              fontSize: CustomSizes.font_12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ]),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  buildConfirmpininput() {
    return Passwordinput(
      hint: 'Confirm Password'.tr,
      maxLength: 12,
      isPassword: true,
      onChanged: (value) {
        // Validate password on type

        bool isValid = PagesUtil.validatePassword(value);

        controller.isPasswordValid.value = isValid;

        // Check if the password is valid and display the appropriate text
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        if (!controller.isPasswordValid.value) {
          return 'Password must be 12'.tr;
        }

        return null;
      },
      controller: controller.passwordController,
      autofocus: false,
    );
  }

  buildpininput() {
    return Passwordinput(
      hint: 'Password'.tr,
      maxLength: 12,
      // moreInstructions: const [
      //   "Maximum  12 digits",
      //   "Only Numbers, letter and special characters",
      // ],
      isPassword: true,
      onChanged: (value) {
        // Validate password on type

        bool isValid = PagesUtil.validatePassword(value);

        controller.isPasswordValid.value = isValid;

        // Check if the password is valid and display the appropriate text
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }

        if (!controller.isPasswordValid.value) {
          return 'Password must be 12'.tr;
        }

        return null;
      },
      controller: controller.passwordController,
      autofocus: false,
    );
  }

  buildPhonenumber() {
    return PhoneNumberInput(
      isMandatory: false,
      hint: '09*****',
      labelText: "Phone number".tr,
      focusNode: controller.phoneFocusNode,
      autofocus: false,
      controller: controller.phoneController,
      onChanged: (value) {
        // Validate password on type
        bool isValid = PagesUtil.isPhoneValidEthiopian(
            value); // Pass the value to validatePassword
        controller.isPhoneValid.value = isValid;

        // Check if the password is valid and display the appropriate text
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Phone Number'.tr;
        }
        if (!controller.isPhoneValid.value) {
          return 'Invalid phone number'.tr;
        }
        return null;
      },
    );
  }

  button() {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.LOGIN);
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: CustomColors.primery,
          borderRadius: BorderRadius.circular(CustomSizes.radius_6),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff3170B5).withOpacity(0.4),
              offset: const Offset(0, 0),
              spreadRadius: 0,
              blurRadius: 50,
            )
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: CustomSizes.mp_v_2,
          ),
          child: Center(
            child: Text(
              "Sign up".tr,
              style: GoogleFonts.poppins(
                color: CustomColors.white,
                fontSize: CustomSizes.font_12 * 1.2,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HeaderContainer extends StatelessWidget {
  const HeaderContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            CustomColors.secondary,
            CustomColors.primery.withOpacity(0.5),
          ], end: Alignment.topCenter, begin: Alignment.bottomCenter),
          borderRadius:
              const BorderRadius.only(bottomRight: Radius.circular(100))),
      child: Stack(
        children: <Widget>[
          Positioned(
              bottom: 20,
              left: 20,
              child: Text(
                "Signup".tr,
                style: GoogleFonts.robotoSerif(
                  color: CustomColors.primery,
                  fontSize: CustomSizes.font_14,
                  fontWeight: FontWeight.w600,
                ),
              )),
          Center(
              child: Image.asset(
            width: 30.h,
            height: 30.h,
            Assets.images.logo2.path,
            fit: BoxFit.contain,
          )),
        ],
      ),
    );
  }
}
