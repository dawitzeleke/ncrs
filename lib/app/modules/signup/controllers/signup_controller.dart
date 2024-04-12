import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final phoneFocusNode = FocusNode();
  var isPhoneValid = false.obs;
  var isPasswordValid = false.obs;
  late TextEditingController phoneController = TextEditingController();
  late TextEditingController passwordController = TextEditingController();
}
