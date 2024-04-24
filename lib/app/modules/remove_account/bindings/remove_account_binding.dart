import 'package:get/get.dart';

import '../controllers/remove_account_controller.dart';

class RemoveAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RemoveAccountController>(
      () => RemoveAccountController(),
    );
  }
}
