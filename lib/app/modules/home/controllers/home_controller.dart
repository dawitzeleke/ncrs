import 'package:get/get.dart';

class HomeController extends GetxController {
  List<String> texts = [
    'Power related corruptions'.tr,
    'Bribery related corruptions'.tr,
    'Committed treason related corruptions'.tr,
    'Forged document related corruptions'.tr,
    'Forged document related corruptions'.tr,
    'Other crimes of corruption'.tr
  ];

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
