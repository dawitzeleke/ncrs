import 'package:ecis/app/common/app_toasts.dart';

import 'package:ecis/app/data/enums.dart';

import 'package:ecis/app/modules/login/data/mutation/login_mutuation.dart';

import 'package:ecis/app/modules/signup/controllers/signup_controller.dart';

import 'package:ecis/app/modules/signup/views/widget/otp_screen.dart';

import 'package:ecis/app/routes/app_pages.dart';

import 'package:ecis/config/utils/constants.dart';

import 'package:ecis/services/graphql_conf.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final phoneFocusNode = FocusNode();

  var isPhoneValid = false.obs;

  var isPasswordValid = false.obs;

  late TextEditingController phoneController = TextEditingController();

  late TextEditingController passwordController = TextEditingController();

  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);

  final graphQLConfiguration = GraphQLConfigurationForauth();

  final loginFormKey = GlobalKey<FormState>();

  void checkReg() {
    if (!loginFormKey.currentState!.validate()) return;

    login();
  }

  Future<void> login() async {
    networkStatus.value = NetworkStatus.LOADING;
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      networkStatus.value = NetworkStatus.ERROR;
      AppToasts.showError("No internet connection".tr);
    } else {
      // There is an internet connection

      _normalizePhoneNumber();

      final client = graphQLConfiguration.clientToQuery();

      final result = await client.mutate(
        MutationOptions(
          document: gql(SignInQueryMutation.login),
          variables: {
            'input': {
              'username': "+251${phoneController.text}",
              'password': passwordController.text,
            }
          },
        ),
      );

      if (!result.hasException) {
        await _handleLoginSuccess(result);
      } else {
        await _handleLoginFailure(result);
      }
    }
  }

  void _normalizePhoneNumber() {
    if (phoneController.text.startsWith('09')) {
      phoneController.text = phoneController.text.replaceFirst('09', '9');
    }
  }

  Future<void> _handleLoginSuccess(QueryResult result) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
        Constants.userAccessTokenKey, result.data!["login"]["token"]);

    if (result.data!["login"]["user"]["is_active"] == true) {
      await prefs.setString(Constants.verifyEmail,
          result.data!["login"]["user"]["is_active"].toString());

      await prefs.setString(
          Constants.userId, result.data!["login"]["user"]["id"].toString());
    }

    Get.toNamed(Routes.MAIN_PAGE);
  }

  Future<void> _handleLoginFailure(QueryResult result) async {
    networkStatus.value = NetworkStatus.ERROR;

    if (result.exception != null) {
      final errorMessage = result.exception!.graphqlErrors.isNotEmpty
          ? result.exception!.graphqlErrors[0].message
          : "Failed, try again later".tr;

      if (errorMessage == "The provided credentials are incorrect.") {
        AppToasts.showError("The provided credentials are incorrect".tr);
      } else if (errorMessage.contains("Your account is not verified")) {
        AppToasts.showError("Your phone number is not verified".tr);

        Get.put(SignupController());

        Get.to(OtpScreen(phone: phoneController.text));
      } else {
        AppToasts.showError(errorMessage);
      }
    }
  }
}
