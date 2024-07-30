import 'dart:async';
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
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

class CreateReportController extends GetxController {
  final complainFormKey = GlobalKey<FormBuilderState>();

  var clicked = false.obs;
  var isDocumentAvailable = false.obs;
  var isEvidenceAvailable = false.obs;
  var isCorruption = false.obs;
  var isReferred = false.obs;

  bool uploaded = false;

  RxList<String> fileExtensions = <String>[].obs;
  RxList<String> meFiles = <String>[].obs;
  RxList<String> fileNames = <String>[].obs;
  RxList<double> fileSizes = <double>[].obs;

  final TextEditingController firstName = TextEditingController();
  final TextEditingController middleName = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  final TextEditingController detail = TextEditingController();
  final TextEditingController evidence = TextEditingController();
  final TextEditingController fullName = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController workplace = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController associated = TextEditingController();

  dynamic argumentData = Get.arguments;
  var reportCategoriesId = "";

  GraphQLCommonApi graphQLCommonApi = GraphQLCommonApi();
  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);
  RxList<ReportCategorieModel> reportCategorieModels =
      <ReportCategorieModel>[].obs;

  List<http.MultipartFile> docFiles = [];
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchReportTypeData();
  }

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
          "7. Crimes of theft and concealment in the course of employment (Article 15),"
              .tr,
      "answer": "በስልጣን አላግባብ መገልገል (አንቀፅ 9) ማለት አንድ ሰው ........",
    },
    {
      "question": "8. Acting under false authority (Article 16), ".tr,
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
          "12. Granting or denying permission illegally (Article 20),".tr,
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
  ];

  Future<void> fetchReportTypeData() async {
    networkStatus.value = NetworkStatus.LOADING;
    try {
      final result = await graphQLCommonApi
          .query(GetReportCategoriesQuery.getreportcategories(), {});
      if (result != null) {
        reportCategorieModels.value = (result['all_report_categories'] as List)
            .map((e) => ReportCategorieModel.fromJson(e))
            .toList();
        networkStatus.value = NetworkStatus.SUCCESS;
      }
    } catch (e) {
      print(e);
      networkStatus.value = NetworkStatus.ERROR;
    }
  }

  bool validateForm() {
    var isValid = complainFormKey.currentState!.validate();
    if (!isValid) return false;
    complainFormKey.currentState!.save();
    submitReport();
    return true;
  }

  void submitReport() async {
    networkStatus.value = NetworkStatus.LOADING;
    GraphQLClient client = graphQLConfiguration.clientToQuery();
    try {
      if (docFiles.isNotEmpty) {
        docFiles = await uploadFiles(selectedFiles);
      }
      final result = await sendReportMutation(client, docFiles);
      if (result.hasException) {
        handleError(result.exception.toString());
        networkStatus.value = NetworkStatus.ERROR;
      } else {
        handleSuccess("Report Sent".tr);
        networkStatus.value = NetworkStatus.SUCCESS;
      }
    } catch (e) {
      print(e);
      networkStatus.value = NetworkStatus.ERROR;
      handleError("An unexpected error occurred. Please try again later.".tr);
    }
  }

  Future<QueryResult> sendReportMutation(
      GraphQLClient client, List<http.MultipartFile> docFiles) async {
    return await client.mutate(
      MutationOptions(
        document: gql(ReportMutation.report),
        variables: <String, dynamic>{
          'input': {
            'description': detail.text,
            'institution_name': workplace.text,
            'responsible_person': fullName.text,
            'responsible_person_address': address.text,
            'report_category_id': reportCategoriesId,
            'report_place': isEvidenceAvailable.value ? evidence.text : "null",
            'share_contact': isReferred.value,
            'is_corruption': isCorruption.value,
            'first_name': firstName.text,
            'father_name': middleName.text,
            'grand_father_name': lastName.text,
            'attachments': docFiles,
          }
        },
      ),
    );
  }

  Future<List<http.MultipartFile>> uploadFiles(List<PlatformFile> files) async {
    List<http.MultipartFile> uploadedFiles = [];
    for (PlatformFile platformFile in files) {
      final File file = File(platformFile.path!);
      if (!file.existsSync()) continue;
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

  void handleError(String errorMessage) {
    AppToasts.showError(errorMessage);
  }

  void handleSuccess(String successMessage) async {
    clearForm();
    Get.find<HomeController>().fetchReports();

    AppToasts.showSuccess(successMessage);
    await Get.offNamed(Routes.MAIN_PAGE);
  }

  void clearForm() {
    clicked.value = false;
    isDocumentAvailable.value = false;
    isEvidenceAvailable.value = false;
    isCorruption.value = false;
    isReferred.value = false;
    fileExtensions.clear();
    meFiles.clear();
    fileNames.clear();
    fileSizes.clear();
    firstName.clear();
    middleName.clear();
    associated.clear();
    lastName.clear();
    detail.clear();
    evidence.clear();
    fullName.clear();
    address.clear();
    workplace.clear();
    phone.clear();
    docFiles.clear();
    selectedFiles.clear();
  }
}

class DocPathModel {
  String? path;

  DocPathModel({this.path});

  Map<String, dynamic> toJson() => {"path": path};
}
