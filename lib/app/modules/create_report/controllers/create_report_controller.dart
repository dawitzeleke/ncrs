import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

class CreateReportController extends GetxController {
  final complainFromKey = GlobalKey<FormBuilderState>();

  var isAgency = false.obs;
  var isEMDMSServices = false.obs;
  var isForeignEntity = false.obs;

  final TextEditingController firstName = TextEditingController();
  final TextEditingController middleName = TextEditingController();
  final TextEditingController lastName = TextEditingController();

  List<Map<String, dynamic>> data = [
    {
      "question": "Renew origin application",
      "answer":
          "Is applied only by former Ethiopian citizen, and foreign citizen with Ethiopian parents and individual married to person with Origin ID.",
    },
    {
      "question": "Renew Origin ID Applicant",
      "answer":
          "Who has a previous yellow card should apply for a new Origin ID.",
    },
  ];
}
