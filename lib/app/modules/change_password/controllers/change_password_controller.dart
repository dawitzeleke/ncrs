import 'package:ecis/app/common/app_toasts.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/data/graphql_common_api.dart';
import 'package:ecis/app/modules/change_password/data/mutation/chnagepasswrd.dart';
import 'package:ecis/app/modules/logout/controllers/logout_controller.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  final GlobalKey<FormState> updatePasswordKey = GlobalKey<FormState>();

  GraphQLCommonApi graphQLCommonApiordercancel = GraphQLCommonApi();

  late TextEditingController oldPasswordController,
      newPasswordController,
      confirmPasswordController;

  @override
  void onInit() {
    super.onInit();

    oldPasswordController = TextEditingController();

    newPasswordController = TextEditingController();

    confirmPasswordController = TextEditingController();
  }

  void checkupdate() {
    final isValid = updatePasswordKey.currentState!.validate();

    if (!isValid) {
      return;
    }

    updatePasswordKey.currentState!.save();

    chnagePassword();
  }

  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);

  void chnagePassword() async {
    if (newPasswordController.text == confirmPasswordController.text) {
      networkStatus.value = NetworkStatus.LOADING;

      try {
        final result = await graphQLCommonApiordercancel.mutation(
          ChangepasswordMutation.changepasswordMutation,
          <String, dynamic>{
            'input': {
              'current_password': oldPasswordController.text,
              'password': newPasswordController.text,
              'password_confirmation': confirmPasswordController.text,
            }
          },
        );

        if (result != null) {
          AppToasts.showSuccess("Password updated".tr);

          Future.delayed(const Duration(milliseconds: 1000), () {
            final LogoutController logoutController =
                Get.put(LogoutController());

            logoutController.logout();
          });

          networkStatus.value = NetworkStatus.SUCCESS;
        } else {
          print(result);

          AppToasts.showError("Password not updated".tr);

          networkStatus.value = NetworkStatus.ERROR;
        }
      } catch (e) {
        print(e);

        networkStatus.value = NetworkStatus.ERROR;

        AppToasts.showError("Something went wrong".tr);
      }
    } else {
      networkStatus.value = NetworkStatus.ERROR;
      AppToasts.showError("Password Don't Match".tr);
    }
  }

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
