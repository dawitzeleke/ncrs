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
import 'package:shared_preferences/shared_preferences.dart';

class CreateReportController extends GetxController {
  final complainFromKey = GlobalKey<FormBuilderState>();
  var currentStep = 1.obs; // Observable integer for tracking the current step.

  var clicked = false.obs;

  var isDocumnatAvailable = false.obs;

  var isevidenceAvailable = false.obs;

  bool uploaded = false;
  var leadIcon = " ".obs;

  RxList<String> fileExtension = <String>[].obs;

  RxList<String> meFile = <String>[].obs;

  RxList<String> fileName = <String>[].obs;

  RxList<double> fileSize = <double>[].obs;

  // A map to store questions based on step numbers
  RxMap<int, List<Map<String, dynamic>>> stepQuestions =
      RxMap<int, List<Map<String, dynamic>>>({
    1: [],
    2: [],
    3: [],
  });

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
      "question": "1. Abuse of power (Article 9),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........".tr,
    },
    {
      "question": "2. Accepting bribes (Article 10);".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........".tr,
    },
    {
      "question": "3. Receiving undue advantage (Article 11),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........".tr,
    },
    {
      "question":
          "4. Crimes of accepting bribes committed by influential elders and others (Article 12),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........".tr,
    },
    {
      "question":
          "5. Directing the work of a government or public organization in an unauthorized manner (Article 13),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........".tr,
    },
    {
      "question": "6. Misappropriation of entrusted property (Article 14),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "7. Crimes of theft and concealment in the course of employment (Article 15)"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "8. Acting under false authority (Article 16),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "9. Illegal assembly or incitement (Article 17),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "10. Evading legal issues (Article 18),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "11. Acquiring valuable things without payment or at an insufficient price (Article 19),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "12. Granting or denying permission illegally (Article 20)".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "13. Laundering of property or money of unknown origin (Article 21),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "14. Disclosing work secrets (Article 22),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "15. Presenting money or property found in crime as legal and aiding in the crime (Article 33),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "16. Destroying or damaging documents of a government or public organization (Article 24),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "17. Giving bribes or undue advantage (Article 25),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "18. Providing valuable things without payment or at an insufficient price (Article 26),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "19. Acceptance (Article 27),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "20. Using non-existent authority (Article 28),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "21. Acting in personal interest (Article 29),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "22. Giving preferential treatment in elections (Article 30),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "23. Severe faith betrayal (Article 31),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "24. Severe negligence (Article 32),".tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question":
          "25. Presenting money or property found in crime as legal and aiding in the crime (Article 33),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
  ];
  dynamic argumentdata = Get.arguments;
  var reportCategoriesId = "";
  @override
  void onInit() {
    super.onInit();
    loadNames();


    fetchReportTypeData();

    // Example: Distributing questions across steps
    updateQuestionsForStep(
        1, data.sublist(0, 8)); // First 8 questions for step 1
    updateQuestionsForStep(
        2, data.sublist(8, 16)); // Next 8 questions for step 2
    updateQuestionsForStep(
        3, data.sublist(16, data.length)); // Remaining for step 3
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

  Future<void> loadNames() async {
    final prefs = await SharedPreferences.getInstance();
    firstName.text = prefs.getString('firstName') ?? '';
    middleName.text = prefs.getString('middleName') ?? '';
    lastName.text = prefs.getString('lastName') ?? '';
  }

  Future<void> saveNames() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('firstName', firstName.text);
    await prefs.setString('middleName', middleName.text);
    await prefs.setString('lastName', lastName.text);
  }

  bool validateForm() {
    var isValid = complainFromKey.currentState!.validate();
    if (!isValid) return false;
    complainFromKey.currentState!.save();
    submitReport();
    return true;
  }
// Consider adding a comment explaining what report() does

  List<http.MultipartFile> docFiles = [];

  RxList<PlatformFile> selectedFile = <PlatformFile>[].obs;

  void submitReport() async {
    networkStatus.value = NetworkStatus.LOADING;
    GraphQLClient client = graphQLConfiguration.clientToQuery();

    try {
      if (docFiles != null) {
        docFiles = await uploadFilesDoc(selectedFile);
      }

      final result = await sendReportMutation(client, docFiles);

      if (result.hasException) {
        print("Error: ${result.exception.toString()}");
        //  handleError(result.exception.toString());
        handleError("An unexpected error occurred. Please try again later.".tr);
        networkStatus.value = NetworkStatus.ERROR;
      } else {
        networkStatus.value = NetworkStatus.SUCCESS;
        handleSuccess("Report Sent".tr);
      }
    } catch (e) {
      networkStatus.value = NetworkStatus.ERROR;
      print("Unexpected error: $e");
      handleError("An unexpected error occurred. Please try again later.".tr);
    }
  }

  // Method to update the current step.
  void updateStep(int step) {
    if (step > 0 && step <= 4) {
      // Assuming 4 is the total number of steps.
      currentStep.value = step;
    }
  }

  // A method to initialize or update questions for each step
  void updateQuestionsForStep(int step, List<Map<String, dynamic>> questions) {
    if (stepQuestions.containsKey(step)) {
      stepQuestions[step] = questions;
    }
  }

  void handleError(String errorMessage) {
    AppToasts.showError(errorMessage);
  }

  void handleSuccess(String successMessage) async {
    Get.find<HomeController>().fetchReports();
    clicked.value = false;
    isDocumnatAvailable.value = false;

    fullname.clear();

    firstName.clear();
    middleName.clear();
    associated.clear();
    lastName.clear();
    detail.clear();
    evidence.clear();
    meFile.clear();
    fileName.clear();
    fileSize.clear();
    fileExtension.clear();
    address.clear();
    workplace.clear();
    phone.clear();
    docFiles.clear();
    selectedFile.clear();
    isCorrupation.value = false;
    isRefered.value = false;
    isevidenceAvailable.value = false;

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
    // print("Sending report mutation with variables:");
    // print({
    //   'description': detail.text,
    //   'institution_name': workplace.text,
    //   'responsible_person': fullname.text,
    //   'responsible_person_address': address.text,
    //   'report_category_id': reportCategoriesId,
    //   'report_place': isevidenceAvailable.value ? evidence.text : "null",
    //   'share_contact': isRefered.value,
    //   'is_corruption': isCorrupation.value,
    //   'first_name': firstName.text,
    //   'father_name': middleName.text,
    //   'grand_father_name': lastName.text,
    //   'attachments': docFiles.fold(
    //       "", (previousValue, element) => previousValue + element.filename!),
    // });

    return await client.mutate(
      MutationOptions(
        document: gql(ReportMutation.report),
        variables: <String, dynamic>{
          'input': {
            'description': detail.text,
            'institution_name': workplace.text,
            'responsible_person': fullname.text,
            'responsible_person_address': address.text,
            //  'responsible_person_phone': phone.text,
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

    // Check if the input list is null or empty
    if (files == null || files.isEmpty) {
      print('No files to upload.');
      return uploadedFiles;
    }

    // Iterate through each PlatformFile representing a selected file
    for (PlatformFile platformFile in files) {
      // Convert PlatformFile to a File object
      final File file = File(platformFile.path!);

      // Check if file exists
      if (!file.existsSync()) {
        print('File does not exist: ${platformFile.name}');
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
          print('File added for upload: $fileName');
        } catch (e) {
          print('Error processing file: $fileName - $e');
        }
      } else {
        print('Could not determine MIME type for file: $fileName');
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

      //  handleError("GraphQL Error: ${graphQLError.message}");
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
