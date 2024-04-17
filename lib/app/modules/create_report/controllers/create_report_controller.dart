// ignore_for_file: invalid_use_of_protected_member

import 'dart:io';
import 'package:ecis/app/common/app_toasts.dart';

import 'package:ecis/app/data/enums.dart';

import 'package:ecis/app/data/graphql_common_api.dart';

import 'package:ecis/app/modules/create_report/data/model/all_report_categories_model.dart';

import 'package:ecis/app/modules/create_report/data/mutation/report_mutuation.dart';

import 'package:ecis/app/modules/create_report/data/quary/report_categories_quary.dart';
import 'package:ecis/app/routes/app_pages.dart';

import 'package:ecis/main.dart';

import 'package:file_picker/file_picker.dart';

import 'package:flutter/material.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'package:get/get.dart';

import 'package:graphql_flutter/graphql_flutter.dart';

// ignore_for_file: unnecessary_null_comparison

import 'dart:async';

import 'package:http/http.dart' as http;

import 'package:mime/mime.dart';

import 'package:http_parser/http_parser.dart';

class CreateReportController extends GetxController {
  final complainFromKey = GlobalKey<FormBuilderState>();

  var isAgency = false.obs;

  var isEMDMSServices = false.obs;

  var isForeignEntity = false.obs;

  var clicked = false.obs;

  var isDocumnatAvailable = false.obs;

  var isevidenceAvailable = false.obs;

  bool uploaded = false;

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

  final TextEditingController phone = TextEditingController();

  var isCorrupation = false.obs;

  var isRefered = false.obs;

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

  @override
  void onInit() {
    super.onInit();

    fetchReportTypeData();
  }

  GraphQLCommonApi graphQLCommonApi = GraphQLCommonApi();

  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);

  RxList<ReportCategorieModel> reportCategorieModel =
      List<ReportCategorieModel>.of([]).obs;

  fetchReportTypeData() async {
    networkStatus.value = NetworkStatus.LOADING;

    try {
      final result = await graphQLCommonApi
          .query(GetReportCategoriesQuery.getreportcategories(), {});

      if (result != null) {
        reportCategorieModel.value = (result['all_report_categories'] as List)
            .map((e) => ReportCategorieModel.fromJson(e))
            .toList();

        networkStatus.value = NetworkStatus.SUCCESS;

        // countLabours.value = getlabour.value.length;
      }
    } on Exception catch (e) {
      print(e);

      networkStatus.value = NetworkStatus.ERROR;
    }
  }

  void check() {
    final isValid = complainFromKey.currentState!.validate();

    if (!isValid) {
      return;
    }

    complainFromKey.currentState!.save();

    report(); // Call report() when the form is valid
  }

  List<http.MultipartFile> docFiles = [];

  RxList<PlatformFile> selectedFile = <PlatformFile>[].obs;

  void report() async {
    networkStatus.value = NetworkStatus.LOADING;

    GraphQLClient client = graphQLConfiguration.clientToQuery();

    // Check if arrays are empty

    try {
      docFiles = await uploadFilesDoc(selectedFile);

      final result = await sendReportMutation(client, docFiles)
          .timeout(const Duration(seconds: 900));

      if (result.hasException) {
        print("jijijiji");

        print("jijijiji${result.exception}");

        if (result.exception is ResponseFormatException) {
          // Handle the non-JSON response (e.g., log it)

          final responseFormatException =
              result.exception as ResponseFormatException;

          print(
              'Non-JSON Response: ${responseFormatException.originalException}');

          handleError("Unexpected response from the server.".tr);
        } else if (result.exception is GraphQLError) {
          // Handle GraphQL errors

          final graphQLError = result.exception as GraphQLError;

          print('GraphQL Error: ${graphQLError.message}');

          handleError("GraphQL Error: ${graphQLError.message}");
        }
      } else {
        // Handle success

        networkStatus.value = NetworkStatus.SUCCESS;

        handleSuccess("Report Sent".tr);

        // navigateToReports();
      }
    } catch (e) {
      print(e);

      handleError("An unexpected error occurred. Please try again later.".tr);

      print("Error: An unexpected error occurred. Please try again later.");
    } finally {
      networkStatus.value = NetworkStatus.ERROR;
    }
  }

  void handleError(String errorMessage) {}

  void handleSuccess(String successMessage) {
    firstName.clear();
    middleName.clear();
    lastName.clear();
    detail.clear();
    evidence.clear();
    fullname.clear();
    address.clear();
    workplace.clear();
    phone.clear();

    AppToasts.showSuccess(successMessage);

    Get.toNamed(Routes.MAIN_PAGE);
  }

  Future<QueryResult> sendReportMutation(
    GraphQLClient client,
    List<http.MultipartFile> docFiles,
  ) async {
    // Print the variables and their values

    return await client.mutate(
      MutationOptions(
        document: gql(ReportMutation.report),
        variables: <String, dynamic>{
          'input': {
            'description': detail.text,

            'institution_name': workplace.text,

            'responsible_person': fullname.text,

            'responsible_person_address': address.text,

            'report_place': evidence.text,
            'share_contact': isRefered.value,
            'is_corruption': isCorrupation.value,
            'first_name': firstName.text,
            'father_name': middleName.text,
            'grand_father_name': lastName.text,

            // 'attachments': {"files": docFiles},
          }
        },
      ),
    );
  }

  Future<List<http.MultipartFile>> uploadFilesDoc(
      List<PlatformFile> files) async {
    List<http.MultipartFile> uploadedFiles = [];

    for (PlatformFile platformFile in files) {
      final File file = File(platformFile.path!);

      if (!file.existsSync()) {
        print('File does not exist: ${file.path}');

        continue;
      }

      final fileName = file.path.split('/').last;

      final mimeType = lookupMimeType(file.path);

      if (mimeType != null) {
        try {
          final fileStream = http.ByteStream(file.openRead());

          final fileLength = await file.length();

          final uploadedFile = http.MultipartFile(
            'files',
            fileStream,
            fileLength,
            filename: fileName,
            contentType: MediaType.parse(mimeType),
          );

          uploadedFiles.add(uploadedFile);
        } catch (e) {
          print('Error processing file: $fileName - $e');
        }
      } else {
        print('Could not determine mime type for file: $fileName');
      }
    }

    return uploadedFiles;
  }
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
