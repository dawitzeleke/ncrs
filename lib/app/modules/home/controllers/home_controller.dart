import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/data/graphql_common_api.dart';
import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';
import 'package:ecis/app/modules/home/data/quary/reports__quary.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static const int tabLength = 4;
  static const String statusClosed = "CLOSED";
  static const String statusPending = "PENDING";
  static const String statusInProgress = "IN_PROGRESS";
  static const String statusNonCorruption = "NON_CORRUPTION";

  final count = 0.obs;
  late final TabController tabController;
  final GraphQLCommonApi graphQLCommonApi = GraphQLCommonApi();
  final Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);
  final RxList<CorruptionReportsModel> allList = <CorruptionReportsModel>[].obs;
  final RxList<CorruptionReportsModel> corruptionReportsModelClosed =
      <CorruptionReportsModel>[].obs;
  final RxList<CorruptionReportsModel> corruptionReportsModelPending =
      <CorruptionReportsModel>[].obs;
  final RxList<CorruptionReportsModel> corruptionReportsModelInprogress =
      <CorruptionReportsModel>[].obs;

  final RxList<CorruptionReportsModel> corruptionReportsModelNonCorruption =
      <CorruptionReportsModel>[].obs;
  List<Widget> featuredNews = [];
  final List<String> images = [
    "https://images.unsplash.com/photo-1688989680825-0790dc6488fa?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
    "https://images.unsplash.com/photo-1664689528330-2d7ad01f8319?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=735&q=80",
    "https://images.unsplash.com/photo-1636910054073-ad228600476e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
  ];

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabLength, vsync: this);
    fetchReports();
  }

  void increment() => count.value++;

  Future<void> fetchReports() async {
    networkStatus.value = NetworkStatus.LOADING;
    try {
      final result =
          await graphQLCommonApi.query(GetReportQuery.getreport(), {});
      if (result != null) {
        _processReportResult(result);
      }
    } catch (e) {
      print(e); // Consider using a logging framework for better error handling
      networkStatus.value = NetworkStatus.ERROR;
    }
  }

  void _processReportResult(Map<String, dynamic> result) {
    allList.value = (result['my_reports'] as List)
        .map((e) => CorruptionReportsModel.fromJson(e))
        .toList();
    print(allList.first.status);
    _filterReportsByStatus();
    networkStatus.value = NetworkStatus.SUCCESS;
  }

  void _filterReportsByStatus() {
    corruptionReportsModelClosed.value =
        _filterReportsByStatusType(statusClosed);
    corruptionReportsModelPending.value =
        _filterReportsByStatusType(statusPending);
    corruptionReportsModelInprogress.value =
        _filterReportsByStatusType(statusInProgress);
    corruptionReportsModelNonCorruption.value =
        _filterReportsByStatusType(statusNonCorruption);
  }

  List<CorruptionReportsModel> _filterReportsByStatusType(String status) {
    return allList.where((element) => element.status == status).toList();
  }
}
