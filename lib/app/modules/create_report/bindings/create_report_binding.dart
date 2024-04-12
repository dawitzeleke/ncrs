import 'package:get/get.dart';

import '../controllers/create_report_controller.dart';

class CreateReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateReportController>(
      () => CreateReportController(),
    );
  }
}
