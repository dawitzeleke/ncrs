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
  var isevidenceAvailable = false.obs;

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
  final TextEditingController evidence = TextEditingController();

  final TextEditingController fullname = TextEditingController();

  final TextEditingController address = TextEditingController();

  final TextEditingController workplace = TextEditingController();

  List<Map<String, dynamic>> data = [
    {
      "question": "Group 1 (ስልጣን ጋር በተያያዘ)  / power related corruptions",
      "answer": [
        "1.	በስልጣን አላግባብ መገልገል (አንቀፅ 9)፣ / Abuse of power",
        "2.	በሌለው ስልጣን መነገድ (አንቀፅ 16)፣  / Trade with no authority",
        "3.	ያላአግባብ ጉዳይን ማጓተት (አንቀፅ 18)፣ / Delaying the matter inappropriately",
        "4.	በሌለው ስልጣን መጠቀም (አንቀፅ 28)፣/  Use of power with no authority",
        "5.	ስራን በማያመች አኳኋን መምራት (አንቀፅ 13)፣/ Conducting work in an unfavorable manner",
        "6.	ያላግባብ ፈቃድ መስጠት/ማፅደቅ (አንቀፅ 20)፣ /Improper licensing/approval",
      ],
    },
    {
      "question": "Group 2 (ከጉቦ ጋር በተያያዘ)/ bribery related corruptions",
      "answer": [
        "1.	ጉቦ መቀበል (አንቀፅ 10)፣",
        "2.	የማይገባ ጥቅም መቀበል (አንቀፅ 11)፣",
        "3.	ምንጩ ያልታወቀ ንብረት/ገንዘብ (አንቀፅ 21)፣",
        "4.	ጉቦ መስጠት (አንቀፅ 25)፣",
        "5.	ማቀባበል (አንቀፅ 27)፣ ",
        "6.	አስታራቂ ሽማግሌዎች ጉቦ የመቀበል (አንቀፅ 12)፣",
        "7.	ዋጋ ያለውን ነገር ያለክፍያ/ያለበቂ ክፍያ ማግኘት (አንቀፅ 19)፣",
        "8.	ዋጋ ያለውን ነገር ያለክፍያ/ያለበቂ ክፍያ መስጠት (አንቀፅ 26)፣",
      ],
    },
    {
      "question":
          "Group 3 (ከእምነት ማጉደል ጋር በተያያዘ)  /  committed treason related corruptions",
      "answer": [
        "1.	አደራ በተሰጠው ዕቃ አላግባብ ማዘዝ (አንቀፅ 14)፣",
        "2.	 ከባድ እምነት ማጉደል (አንቀፅ 31)፣",
        "3.	 ከባድ አታላይነት (አንቀፅ 32)፣",
      ],
    },
    {
      "question":
          "Group 4 (ከሐሰተኛ ሰነድ ጋር በተያያዘ) / forged document related corruptions",
      "answer": [
        "1.	የመሰወር ወንጀል (አንቀፅ 15)፣",
        "2.	በህገወጥ መንገድ መሰብሰብ/ማስረከብ (አንቀፅ 17)፣",
        "3.	የስራ ሚስጥርን መግለፅ (አንቀፅ 22)፣",
        "4.	በሐሰተኛ ሰነድ መገልገል (አንቀፅ 23)፣",
        "5.	ሰነዶችን ማጥፋት/ጉዳት ማድረስ (አንቀፅ 24)፣",
      ],
    },
    {
      "question": "Group 5 (ሌሎች የሙስና ወንጀሎች)/ Other crimes of corruption",
      "answer": [
        "1.	በግል ተሰሚነት መነገድ (አንቀፅ 29)፣",
        "2.	በምርጫ ለይ የሚሰጥ መደለያ (አንቀፅ 30)፣",
        "3.	በሙስና ወንጀል የተገኘን ገንዘብ/ንብረት ህጋዊ አስመስሎ ማቅረብ (አንቀፅ 33)፣",
      ],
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
