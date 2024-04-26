// ignore_for_file: invalid_use_of_protected_member, prefer_typing_uninitialized_variables

import 'dart:io';
import 'package:ecis/app/common/app_toasts.dart';

import 'package:ecis/app/data/enums.dart';

import 'package:ecis/app/data/graphql_common_api.dart';

import 'package:ecis/app/modules/create_report/data/model/all_report_categories_model.dart';

import 'package:ecis/app/modules/create_report/data/mutation/report_mutuation.dart';

import 'package:ecis/app/modules/create_report/data/quary/report_categories_quary.dart';
import 'package:ecis/app/modules/home/controllers/home_controller.dart';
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
  final TextEditingController associated = TextEditingController();

  var isCorrupation = false.obs;

  var isRefered = false.obs;

  List<Map<String, dynamic>> data = [
    {
      "question": "1.	በስልጣን አላግባብ መገልገል (አንቀፅ 9)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "2.	ጉቦ መቀበል (አንቀፅ 10)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "3.	የማይገባ ጥቅም መቀበል (አንቀፅ 11)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "4.	አስታራቂ ሽማግሌዎችና ሌሎች ሰዎች የሚፈፅሙት ጉቦ የመቀበል ወንጀል (አንቀፅ 12)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "5.	የመንግስት ወይም የህዝባዊ ድርጅት ስራን በማያመች አኳኋን መምራት (አንቀፅ 13)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "6.	አደራ በተሰጠው ዕቃ አላግባብ ማዘዝ (አንቀፅ 14)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "7.	በስራ ተግባር የሚፈፀም የመውሰድና የመሰወር ወንጀል (አንቀፅ 15)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "8.	በሌለው ስልጣን መነገድ (አንቀፅ 16)፣ ",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "9.	በህገወጥ መንገድ መሰብሰብ ወይም ማስረከብ (አንቀፅ 17)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "10.	ያላአግባብ ጉዳይን ማጓተት (አንቀፅ 18)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "11.	ዋጋ ያለውን ነገር ያለክፍያ ወይም ያለበቂ ክፍያ ማግኘት (አንቀፅ 19)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "12.	ያላግባብ ፈቃድ መስጠት ወይም ማፅደቅ (አንቀፅ 20)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "13.	 ምንጩ ያልታወቀ ንብረት ወይም ገንዘብ ማፍራት (አንቀፅ 21)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "14.	 የስራ ሚስጥርን መግለፅ (አንቀፅ 22)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "15.	 መንግስታዊ ወይም የህዝባዊ ድርጅት ሰነዶችን አስመስሎ ማዘጋጀት፣ ወደ ሐሰት መለወጥ ወይም በሐሰተኛ ሰነድ መገልገል (አንቀፅ 23)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "16.	መንግስታዊ ወይም የህዝባዊ ድርጅት ሰነዶችን ማጥፋት ወይም ጉዳት ማድረስ (አንቀፅ 24)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "17.	ጉቦ ወይም ተገቢ ያልሆነ ጥቅም መስጠት (አንቀፅ 25)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "18.	ዋጋ ያለውን ነገር ያለክፍያ ወይም ያለበቂ ክፍያ መስጠት (አንቀፅ 26)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "19.	ማቀባበል (አንቀፅ 27)፣ ",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "20.	በሌለው ስልጣን መጠቀም (አንቀፅ 28)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "21.	በግል ተሰሚነት መነገድ (አንቀፅ 29)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "22.	በምርጫ ለይ የሚሰጥ መደለያ (አንቀፅ 30)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "23.	ከባድ እምነት ማጉደል (አንቀፅ 31)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "24.	ከባድ አታላይነት (አንቀፅ 32)፣",
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "25.	በሙስና ወንጀል የተገኘን ገንዘብ ወይም ንብረት ህጋዊ አስመስሎ ማቅረብና በወንጀሉ መርዳት (አንቀፅ 33)፣",
      "answer":
          "በሙስና ወንጀል የተገኘን ገንዘብ ወይም ንብረት ህጋዊ አስመስሎ ማቅረብና በወንጀሉ መርዳት (አንቀፅ 33)፣ ማለት አንድ ሰው ........",
    },
  ];
  dynamic argumentdata = Get.arguments;
  var reportCategoriesId = "";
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

  bool check() {
    // Might not need final here
    var isValid = complainFromKey.currentState!.validate();

    if (!isValid) {
      return false;
    }

    complainFromKey.currentState!.save();
    report(); // Call report() when the form is valid

    return true;
  }

// Consider adding a comment explaining what report() does

  List<http.MultipartFile> docFiles = [];

  RxList<PlatformFile> selectedFile = <PlatformFile>[].obs;

  void report() async {
    networkStatus.value = NetworkStatus.LOADING;
    GraphQLClient client = graphQLConfiguration.clientToQuery();

    // Check if arrays are empty

    try {
      if (docFiles != null) {
        docFiles = await uploadFilesDoc(selectedFile);
        // Upload successful, proceed with sending the report
      }
      final result = await sendReportMutation(client, docFiles);
      if (result.hasException) {
        handleError(result.exception.toString());
        print(result.exception);
        networkStatus.value = NetworkStatus.ERROR;
        // hasExceptions(result);
      } else {
        // Handle success

        networkStatus.value = NetworkStatus.SUCCESS;

        handleSuccess("Report Sent".tr);

        // navigateToReports();
      }
    } catch (e) {
      networkStatus.value = NetworkStatus.ERROR;
      print(e);

      handleError("An unexpected error occurred. Please try again later.".tr);

      print("Error: An unexpected error occurred. Please try again later.");
    }
  }

  void handleError(String errorMessage) {
    AppToasts.showError(errorMessage);
  }

  void handleSuccess(String successMessage) async {
    Get.find<HomeController>().fetchReports();
    firstName.clear();
    middleName.clear();
    lastName.clear();
    detail.clear();
    evidence.clear();
    fullname.clear();
    address.clear();
    workplace.clear();
    phone.clear();
    docFiles.clear();
    selectedFile.clear();
    AppToasts.showSuccess(successMessage);
    await Get.offNamed(Routes.MAIN_PAGE);

    if (complainFromKey.currentState != null) {
      complainFromKey.currentState!
          .reset(); // Assuming your form has a GlobalKey
    }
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
            'report_category_id': reportCategoriesId,
            'report_place': isevidenceAvailable.value ? evidence.text : "null",
            'share_contact': isRefered.value,
            'is_corruption': isCorrupation.value,
            'first_name': firstName.text,
            'father_name': middleName.text,
            'grand_father_name': lastName.text,
            'attachments': docFiles,
          }
        },
      ),
    );
  }

  Future<List<http.MultipartFile>> uploadFilesDoc(
      List<PlatformFile> files) async {
    // Initialize an empty list for uploaded files
    List<http.MultipartFile> uploadedFiles = [];

    // Iterate through each PlatformFile representing a selected file
    for (PlatformFile platformFile in files) {
      // Convert PlatformFile to a File object
      final File file = File(platformFile.path!);

      // Check if file exists
      if (!file.existsSync()) {
        continue; // Skip to next file if this one doesn't exist
      }

      // Extract file name
      final fileName = file.path.split('/').last;

      // Lookup MIME type
      final mimeType = lookupMimeType(file.path);

      if (mimeType != null) {
        try {
          // Open the file for reading in binary mode
          final fileStream = http.ByteStream(file.openRead());

          // Get the file length (optional: useful for progress tracking)
          final fileLength = await file.length();

          // Create an http.MultipartFile for upload
          final uploadedFile = http.MultipartFile(
            'files', // Field name in the multipart form data (server-side expectation)
            fileStream,
            fileLength, // Can be omitted if not required by the server
            filename: fileName,
            contentType: MediaType.parse(
                mimeType), // MIME type for content identification
          );

          // Add the uploadedFile to the list
          uploadedFiles.add(uploadedFile);
        } catch (e) {
          print('Error processing file: $fileName - $e');
        }
      } else {
        print('Could not determine mime type for file: $fileName');
      }
    }

    // Return the list of uploaded files (or an empty list on failure)
    return uploadedFiles;
  }

  void hasExceptions(QueryResult<Object?> result) {
    if (result.exception is ResponseFormatException) {
      networkStatus.value = NetworkStatus.ERROR;
      // Handle the non-JSON response (e.g., log it)

      final responseFormatException =
          result.exception as ResponseFormatException;

      print('Non-JSON Response: ${responseFormatException.originalException}');

      handleError("Unexpected response from the server.".tr);
    } else if (result.exception is GraphQLError) {
      networkStatus.value = NetworkStatus.ERROR;
      // Handle GraphQL errors

      final graphQLError = result.exception as GraphQLError;

      print('GraphQL Error: ${graphQLError.message}');

      handleError("GraphQL Error: ${graphQLError.message}");
    }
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
