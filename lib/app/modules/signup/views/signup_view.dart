import 'package:ecis/app/common/form/password_input.dart';
import 'package:ecis/app/common/form/phone_number_input.dart';
import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/modules/signup/controllers/signup_controller.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/config/utils/pages_util.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  late SignupController controller;

  @override
  void initState() {
    controller = Get.put(SignupController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 10),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              child: Column(
                children: <Widget>[
                  const HeaderContainer(),
                  SizedBox(height: 2.h),
                  Text(
                    "Signup".tr,
                    style: GoogleFonts.robotoSerif(
                      color: CustomColors.primery,
                      fontSize: CustomSizes.font_14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    height: 60.h,
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: SignupForm(controller: controller),
                  ),
                ],
              ),
            ),
          ),
          Obx(
            () => controller.networkStatus.value == NetworkStatus.LOADING
                ? const CustomLoadingWidget()
                : const SizedBox(),
          )
        ],
      ),
    );
  }
}

class SignupForm extends StatelessWidget {
  final SignupController controller;

  const SignupForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.disabled,
      key: controller.regFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          UsernameInput(controller: controller),
          PhoneNumberInputField(controller: controller),
          PasswordInputField(controller: controller),
          ConfirmPasswordInputField(controller: controller),
          SizedBox(height: 1.h),
          const ForgotPassword(),
          SizedBox(height: 1.h),
          SignupButton(controller: controller),
          const Spacer(),
          const AlreadyHaveAccount(),
        ],
      ),
    );
  }
}

class UsernameInput extends StatelessWidget {
  final SignupController controller;

  const UsernameInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Passwordinput(
      textInputAction: TextInputAction.next,
      hint: 'Full Name'.tr,
      maxLength: 50,
      isPassword: false,
      onChanged: (value) {
        bool isValid = PagesUtil.validatePassword(value);
        controller.isPasswordValid.value = isValid;
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your User Name'.tr;
        }
        return null;
      },
      controller: controller.fullnameController,
      autofocus: false,
    );
  }
}

class PhoneNumberInputField extends StatelessWidget {
  final SignupController controller;

  const PhoneNumberInputField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return PhoneNumberInput(
      isMandatory: false,
      textInputAction: TextInputAction.next,
      hint: '09*****',
      labelText: "Phone number".tr,
      focusNode: controller.phoneFocusNode,
      autofocus: false,
      controller: controller.phoneController,
      onChanged: (value) {
        bool isValid = PagesUtil.isPhoneValidEthiopian(value);
        controller.isPhoneValid.value = isValid;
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
}

class PasswordInputField extends StatelessWidget {
  final SignupController controller;

  const PasswordInputField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Passwordinput(
      textInputAction: TextInputAction.next,
      hint: 'Password'.tr,
      maxLength: 8,
      isPassword: true,
      onChanged: (value) {
        bool isValid = PagesUtil.validatePassword(value);
        controller.isPasswordValid.value = isValid;
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }
        if (!controller.isPasswordValid.value) {
          return 'Password must be 8 length'.tr;
        }
        return null;
      },
      controller: controller.passwordController,
      autofocus: false,
    );
  }
}

class ConfirmPasswordInputField extends StatelessWidget {
  final SignupController controller;

  const ConfirmPasswordInputField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Passwordinput(
      hint: 'Confirm Password'.tr,
      textInputAction: TextInputAction.done,
      maxLength: 8,
      isPassword: true,
      onChanged: (value) {
        bool isValid = PagesUtil.validatePassword(value);
        controller.isPasswordValid.value = isValid;
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your Password'.tr;
        }
        if (!controller.isPasswordValid.value) {
          return 'Password must be 8 length'.tr;
        }
        return null;
      },
      controller: controller.coPasswordController,
      autofocus: false,
    );
  }
}

class SignupButton extends StatelessWidget {
  final SignupController controller;

  const SignupButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.checkReg();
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
          padding: EdgeInsets.symmetric(vertical: CustomSizes.mp_v_2),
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

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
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
            text: "Login".tr,
            style: GoogleFonts.robotoSerif(
              color: CustomColors.primery,
              fontSize: CustomSizes.font_12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ]),
      ),
    );
  }
}

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      alignment: Alignment.centerRight,
      child: Text(
        "Forgot Password?".tr,
        style: GoogleFonts.robotoSerif(
          color: CustomColors.primery,
          fontSize: CustomSizes.font_12,
          fontWeight: FontWeight.w600,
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
      height: MediaQuery.of(context).size.height * 0.3,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            CustomColors.secondary,
            CustomColors.primery.withOpacity(0.5),
          ],
          end: Alignment.topCenter,
          begin: Alignment.bottomCenter,
        ),
        borderRadius:
            const BorderRadius.only(bottomRight: Radius.circular(100)),
      ),
      child: Stack(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 19.0),
            child: Center(
              child: Image.asset(
                width: 30.h,
                height: 30.h,
                Assets.images.logo2.path,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
