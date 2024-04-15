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


class SignupController extends GetxController {

  final phoneFocusNode = FocusNode();


  final isPhoneValid = false.obs;


  final isPasswordValid = false.obs;


  final regFormKey = GlobalKey<FormState>();


  final phoneController = TextEditingController();


  final fullnameController = TextEditingController();


  final passwordController = TextEditingController();


  final coPasswordController = TextEditingController();


  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);


  final graphQLConfiguration = GraphQLConfigurationForauth();


  Future<void> signUp() async {

    networkStatus.value = NetworkStatus.LOADING;


    if (phoneController.text.startsWith('09')) {

      phoneController.text = phoneController.text.replaceFirst('09', '9');

    }


    if (passwordController.text == coPasswordController.text) {

      final client = graphQLConfiguration.clientToQuery();


      final result = await client.mutate(

        MutationOptions(

          document: gql(SignupQueryMutation.register),

          variables: {

            'input': {

              'name': fullnameController.text,

              'username': "+251${phoneController.text}",

              'password': passwordController.text,

              'password_confirmation': coPasswordController.text,

            },

          },

        ),

      );


      if (result.hasException) {

        networkStatus.value = NetworkStatus.ERROR;


        print(result.exception);


        final errors = result.exception!.graphqlErrors;


        if (errors.isNotEmpty) {

          final errorMessage = errors[0].message;


          if (errorMessage

              .contains("Validation failed for the field [register]")) {

            AppToasts.showError("Phone number has already been taken".tr);

          } else {

            AppToasts.showError("failed, try again later".tr);

          }

        } else {

          AppToasts.showError("failed, try again later".tr);

        }


        return;

      }


      networkStatus.value = NetworkStatus.SUCCESS;


      Get.delete<SignupController>();


      AppToasts.showSuccess("You have successfully registered".tr);


      Get.toNamed(Routes.LOGIN);


      // Get.to(OtpScreen(


      //   phone: phoneController.text,


      // ));

    } else {

      networkStatus.value = NetworkStatus.ERROR;


      AppToasts.showError("Password donot match".tr);

    }

  }


  void checkReg() {

    if (!regFormKey.currentState!.validate()) return;


    signUp();

  }


  //OTP


  //OTP


  var resendotpstarted = false.obs;


  var otp = "".obs;


  var verificationOtp = false.obs;


  void verification(String phone) async {

    print(phoneController.text);


    verificationOtp(true);


    GraphQLClient client = graphQLConfiguration.clientToQuery();


    QueryResult result = await client.mutate(

      MutationOptions(

        document: gql(OTPQueryMutation.otp),

        variables: <String, dynamic>{

          'input': {

            'code': otp.value,

            'username': "+251$phone",

          }

        },

      ),

    );


    if (!result.hasException) {

      verificationOtp(false);


      if (result.data!['verifyOtp']["status"]

          .toString()

          .contains("INVALID_OTP")) {

        AppToasts.showError("Invalid OTP".tr);

      } else if (result.data!['verifyOtp']["status"]

          .toString()

          .contains("VERIFIED")) {

        Get.offAllNamed(Routes.LOGIN);

      }

    } else {

      verificationOtp(false);


      print(result.exception);


      AppToasts.showError("Something went wrong".tr);

    }

  }


  resendOtp() async {

    resendotpstarted(true);


    GraphQLClient client = graphQLConfiguration.clientToQuery();


    QueryResult result = await client.mutate(

      MutationOptions(

        document: gql(ResendOTPQueryMutation.resenddotp),

        variables: <String, dynamic>{

          'input': {

            'username': "+251${phoneController.text}",

          }

        },

      ),

    );


    if (!result.hasException) {

      resendotpstarted(false);


      AppToasts.showError("OTP resent".tr);

    } else {

      resendotpstarted(false);


      print(result.exception);


      AppToasts.showError("Something went wrong".tr);

    }

  }

}

