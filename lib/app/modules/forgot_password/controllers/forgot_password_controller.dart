// ignore_for_file: non_constant_identifier_names

import 'package:ecis/app/common/app_toasts.dart';
import 'package:ecis/app/data/enums.dart';

import 'package:ecis/app/modules/forgot_password/mutation/forgot_mutuation.dart';

import 'package:ecis/app/modules/forgot_password/views/widget/otp_forgot.dart';

import 'package:ecis/app/routes/app_pages.dart';

import 'package:ecis/config/utils/pages_util.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:graphql_flutter/graphql_flutter.dart';

import '../../../../services/graphql_conf.dart';

class ForgotPasswordController extends GetxController {
  final count = 0.obs;

  final phoneFocusNode = FocusNode();

  final isPhoneValid = false.obs;

  final GlobalKey<FormState> resetformKey = GlobalKey<FormState>();

  GraphQLConfigurationForauth graphQLConfiguration =
      GraphQLConfigurationForauth();

  late TextEditingController phoneController,
      passwordController,
      passwordConfirmController;

  var forgoting = false.obs;

  var isforgotSucess = false.obs;

  String? validatephone(String value) {
    if (!PagesUtil.isPhoneValidEthiopian(value)) {
      return "Please Provide valid Phone Number!".tr;
    }

    return null;
  }

  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);
  @override
  void onInit() {
    super.onInit();

    phoneController = TextEditingController();

    passwordController = TextEditingController();

    passwordConfirmController = TextEditingController();
  }

  void check() {
    if (!resetformKey.currentState!.validate()) return;

    ForgotPassword();
  }

  void ForgotPassword() async {
    forgoting(true);

    if (phoneController.text.startsWith('09')) {
      phoneController.text = phoneController.text.replaceFirst('09', '9');
    }

    GraphQLClient client = graphQLConfiguration.clientToQuery();

    try {
      QueryResult result = await client.mutate(
        MutationOptions(
          document: gql(ForgotMutation.forgot),
          variables: <String, dynamic>{
            'input': {
              'username': "+251${phoneController.text}",
            }
          },
        ),
      );

      if (!result.hasException) {
        AppToasts.showSuccess(
          "We have sent Otp".tr,
        );

        forgoting(false);

        isforgotSucess(true);

        Future.delayed(const Duration(seconds: 1), () {
          Get.off(OtpScreenForgot(
            phone: phoneController.text,
          ));
        });
      } else {
        isforgotSucess(false);

        forgoting(false);

        print(result);

        AppToasts.showError(
          "We have sent Otp".tr,
        );
      }
    } catch (error) {
      // Handle the exception here

      print('Exception occurred: $error');

      isforgotSucess(false);

      forgoting(false);

      AppToasts.showError(
        "An error occurred, try again later".tr,
      );
    }
  }

  var otp = "".obs;

  var isresetStarted = false.obs;

  void resetPassword(String phone) async {
    isresetStarted(true);

    GraphQLClient client = graphQLConfiguration.clientToQuery();

    if (passwordController.text == passwordConfirmController.text) {
      try {
        QueryResult result = await client.mutate(
          MutationOptions(
            document: gql(ResetMutation.reset),
            variables: <String, dynamic>{
              'input': {
                'username': "+251$phone",
                'code': otp.value,
                'password': passwordController.text,
                'password_confirmation': passwordConfirmController.text,
              }
            },
          ),
        );

        if (!result.hasException) {
          print(result.data!);

          isresetStarted(false);

          if (result.data!['resetPassword']["status"]
              .toString()
              .contains("INVALID_OTP")) {
            AppToasts.showError(
              "Invalid OTP".tr,
            );
          } else if (result.data!['resetPassword']["status"]
              .toString()
              .contains("PASSWORD_RESET_FAILED")) {
            AppToasts.showError(
              "Something went wrong".tr,
            );
          } else if (result.data!['resetPassword']["status"]
              .toString()
              .contains("PASSWORD_RESET")) {
            AppToasts.showSuccess(
              "Password Reset".tr,
            );

            Get.offAllNamed(Routes.LOGIN);
          }
        } else {
          isresetStarted(false);

          print(result.exception);

          AppToasts.showError(
            "Something went wrong".tr,
          );
        }
      } catch (error) {
        // Handle the exception here

        print('Exception occurred: $error');

        isresetStarted(false);

        ;

        AppToasts.showSuccess(
          "An error occurred, try again later".tr,
        );
      }
    } else {
      isresetStarted(false);

      AppToasts.showError(
        "Password Don't Match".tr,
      );
    }
  }

  void increment() => count.value++;

  String? validatePin(String value) {
    if (value.isEmpty) {
      return 'Please enter a pin'.tr;
    } else if (value.length < 4 || value.length > 6) {
      // Modified condition

      return 'Pin must be between 4 and 6 digits long'
          .tr; // Modified error message
    } else if (!isNumeric(value)) {
      return 'Pin must contain only numeric digits'.tr;
    } else {
      return null;
    }
  }

  bool isNumeric(String value) {
    return double.tryParse(value) != null;
  }
}
