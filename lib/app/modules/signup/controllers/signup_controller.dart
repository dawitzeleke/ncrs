import 'package:ecis/app/common/app_toasts.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/modules/signup/data/muatation/otp_mutation.dart';
import 'package:ecis/app/modules/signup/data/muatation/resendotp_mutation.dart';
import 'package:ecis/app/modules/signup/data/muatation/signup_mutuation.dart';
import 'package:ecis/app/modules/signup/views/widget/otp_screen.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/services/graphql_conf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class SignupController extends GetxController {
  // Focus Nodes
  final phoneFocusNode = FocusNode();

  // Form Keys
  final regFormKey = GlobalKey<FormState>();

  // Text Controllers
  final phoneController = TextEditingController();
  final fullnameController = TextEditingController();
  final passwordController = TextEditingController();
  final coPasswordController = TextEditingController();

  // Reactive Variables
  final isPhoneValid = false.obs;
  final isPasswordValid = false.obs;
  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);
  var resendOtpStarted = false.obs;
  var otp = "".obs;
  var verificationOtp = false.obs;

  // GraphQL Configuration
  final graphQLConfiguration = GraphQLConfigurationForauth();

  // Sign Up Method
  Future<void> signUp() async {
    networkStatus.value = NetworkStatus.LOADING;
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      networkStatus.value = NetworkStatus.ERROR;
      AppToasts.showError("No internet connection".tr);
    } else {
      //   networkStatus.value = NetworkStatus.LOADING;

      _normalizePhoneNumber();

      if (passwordController.text == coPasswordController.text) {
        final client = graphQLConfiguration.clientToQuery();
        final result = await client.mutate(
          MutationOptions(
            document: gql(SignupQueryMutation.register),
            variables: _buildSignUpVariables(),
          ),
        );

        if (result.hasException) {
          networkStatus.value = NetworkStatus.ERROR;
          _handleGraphQLError(result.exception);
          return;
        }

        networkStatus.value = NetworkStatus.SUCCESS;
        AppToasts.showSuccess(
            "You have successfully registered please verify otp".tr);

        Get.to(OtpScreen(phone: phoneController.text));
      } else {
        networkStatus.value = NetworkStatus.ERROR;
        AppToasts.showError("Password do not match".tr);
      }
    }
  }

  // Check Registration Form
  void checkReg() {
    if (!regFormKey.currentState!.validate()) return;
    signUp();
  }

  // OTP Verification
  void verification(String phone) async {
    verificationOtp(true);
    final client = graphQLConfiguration.clientToQuery();
    final result = await client.mutate(
      MutationOptions(
        document: gql(OTPQueryMutation.otp),
        variables: _buildOtpVariables(phone),
      ),
    );

    verificationOtp(false);

    if (!result.hasException) {
      _handleOtpVerification(result.data!['verifyOtp']["status"]);
    } else {
      _handleGraphQLError(result.exception);
    }
  }

  // Resend OTP
  Future<void> resendOtp(String phone) async {
    resendOtpStarted(true);
    final client = graphQLConfiguration.clientToQuery();
    final result = await client.mutate(
      MutationOptions(
        document: gql(ResendOTPQueryMutation.resenddotp),
        variables: _buildResendOtpVariables(phone),
      ),
    );

    resendOtpStarted(false);

    if (!result.hasException) {
      AppToasts.showError("OTP resent".tr);
    } else {
      _handleGraphQLError(result.exception);
    }
  }

  // Helper Methods
  void _normalizePhoneNumber() {
    if (phoneController.text.startsWith('09')) {
      phoneController.text = phoneController.text.replaceFirst('09', '9');
    }
  }

  Map<String, dynamic> _buildSignUpVariables() {
    return {
      'input': {
        'name': fullnameController.text,
        'username': "+251${phoneController.text}",
        'password': passwordController.text,
        'password_confirmation': coPasswordController.text,
      },
    };
  }

  Map<String, dynamic> _buildOtpVariables(String phone) {
    return {
      'input': {
        'code': otp.value,
        'username': "+251$phone",
      },
    };
  }

  Map<String, dynamic> _buildResendOtpVariables(String phone) {
    return {
      'input': {
        'username': "+251$phone",
      },
    };
  }

  void _handleGraphQLError(OperationException? exception) {
    if (exception == null) return;

    print(exception);
    final errors = exception.graphqlErrors;

    if (errors.isNotEmpty) {
      final errorMessage = errors[0].message;
      if (errorMessage.contains("Validation failed for the field [register]")) {
        AppToasts.showError("Phone number has already been taken".tr);
      } else {
        AppToasts.showError("Failed, try again later".tr);
      }
    } else {
      AppToasts.showError("Failed, try again later".tr);
    }
  }

  void _handleOtpVerification(String status) {
    if (status.contains("INVALID_OTP")) {
      AppToasts.showError("Invalid OTP".tr);
    } else if (status.contains("VERIFIED")) {
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
