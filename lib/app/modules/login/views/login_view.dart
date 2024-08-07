import 'package:ecis/app/common/form/password_input.dart';
import 'package:ecis/app/common/form/phone_number_input.dart';
import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/modules/login/controllers/login_controller.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/config/utils/pages_util.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMainContent(context),
          Obx(
            () => controller.networkStatus.value == NetworkStatus.LOADING
                ? const CustomLoadingWidget()
                : const SizedBox(),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 20),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,
        child: Column(
          children: <Widget>[
            const HeaderContainer(),
            SizedBox(height: 2.h),
            _buildLoginTitle(),
            Container(
              height: 60.h,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: _buildBodyContent(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginTitle() {
    return Text(
      "Login".tr,
      style: GoogleFonts.robotoSerif(
        color: CustomColors.primery,
        fontSize: CustomSizes.font_14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildBodyContent(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.disabled,
      key: controller.loginFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          SizedBox(height: 2.h),
          _buildPhoneNumberInput(),
          SizedBox(height: 2.h),
          _buildPasswordInput(),
          SizedBox(height: 4.h),
          _buildForgotPassword(),
          SizedBox(height: 7.h),
          _buildLoginButton(),
          const Spacer(),
          _buildSignUpPrompt(),
        ],
      ),
    );
  }

  Widget _buildPhoneNumberInput() {
    return PhoneNumberInput(
      textInputAction: TextInputAction.next,
      isMandatory: false,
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

  Widget _buildPasswordInput() {
    return Passwordinput(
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

  Widget _buildLoginButton() {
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
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: CustomSizes.mp_v_2),
          child: Center(
            child: Text(
              "Login".tr,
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

  Widget _buildSignUpPrompt() {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.SIGNUP);
      },
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "Don't have an account?".tr,
              style: GoogleFonts.robotoSerif(
                color: CustomColors.black,
                fontSize: CustomSizes.font_12,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: "Sign up".tr,
              style: GoogleFonts.robotoSerif(
                color: CustomColors.primery,
                fontSize: CustomSizes.font_12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForgotPassword() {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.FORGOT_PASSWORD);
      },
      child: Container(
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
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(100),
        ),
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
