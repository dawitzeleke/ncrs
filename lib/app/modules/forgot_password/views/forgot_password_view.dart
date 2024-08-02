import 'package:ecis/app/common/app_toasts.dart';

import 'package:ecis/app/common/form/phone_number_input.dart';
import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/modules/login/views/login_view.dart';

import 'package:ecis/config/themes/app_theme.dart';

import 'package:ecis/config/utils/pages_util.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/forgot_password_controller.dart';

import 'package:sizer/sizer.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({Key? key}) : super(key: key);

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
          Positioned(
            top: 12.0,
            left: 12.0,
            child: SafeArea(
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Get.back();
                },
              ),
            ),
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
            _buildForgotTitle(),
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

  Widget _buildBodyContent(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.disabled,
      key: controller.resetformKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          SizedBox(height: 2.h),
          Text(
            "Please enter your Phone number".tr,
            style: TextStyle(
              color: CustomColors.primery,
              fontWeight: FontWeight.w500,
              fontSize: 8.sp,
            ),
            maxLines: 1,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            "You will receive a code to create a new pin.".tr,
            style: TextStyle(
              color: CustomColors.primery,
              fontWeight: FontWeight.w500,
              fontSize: 8.sp,
            ),
            maxLines: 1,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 2.h),
          PhoneNumberInputFieldForgot(controller: controller),
          SizedBox(height: 6.h),
          Obx(() => controller.forgoting.value == true
              ? const CircularProgressIndicator(color: CustomColors.primery)
              : GestureDetector(
                  onTap: () {
                    if (controller.phoneController.text.isNotEmpty) {
                      controller.check();
                    } else {
                      AppToasts.showError(
                        "Please, input you phone number".tr,
                      );
                    }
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
                        "Send".tr,
                        style: TextStyle(
                          color: CustomColors.secondary,
                          fontWeight: FontWeight.w500,
                          fontSize: 11.sp,
                        ),
                      ),
                    ),
                  ),
                )),
        ],
      ),
    );
  }

  Widget _buildForgotTitle() {
    return Text(
      "Forgot password".tr,
      style: GoogleFonts.robotoSerif(
        color: CustomColors.primery,
        fontSize: CustomSizes.font_14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class PhoneNumberInputFieldForgot extends StatelessWidget {
  final ForgotPasswordController controller;

  const PhoneNumberInputFieldForgot({super.key, required this.controller});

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
