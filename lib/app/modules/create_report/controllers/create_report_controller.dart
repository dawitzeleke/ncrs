import 'package:flutter/material.dart';


import 'package:flutter_form_builder/flutter_form_builder.dart';


import 'package:get/get.dart';


class CreateReportController extends GetxController {

  final complainFromKey = GlobalKey<FormBuilderState>();


  var isAgency = false.obs;


  var isEMDMSServices = false.obs;


  var isForeignEntity = false.obs;


  var clicked = false.obs;
  var isDocumnatAvailable = false.obs;


  bool uploaded = false;


  List<DocPathModel> documents = [];


  RxList<String> fileExtension = <String>[].obs;


  RxList<String> meFile = <String>[].obs;

  RxList<String> fileName = <String>[].obs;


  RxList<double> fileSize = <double>[].obs;


  final TextEditingController firstName = TextEditingController();


  final TextEditingController middleName = TextEditingController();


  final TextEditingController lastName = TextEditingController();


  final TextEditingController detail = TextEditingController();


  final TextEditingController fullname = TextEditingController();


  final TextEditingController address = TextEditingController();


  final TextEditingController workplace = TextEditingController();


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


class DocPathModel {

  String? path;


  DocPathModel({

    this.path,

  });


  Map<String, dynamic> toJson() => {

        "path": path,

      };

}

