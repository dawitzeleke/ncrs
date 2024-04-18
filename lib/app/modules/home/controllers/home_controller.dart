import 'package:ecis/app/data/enums.dart';

import 'package:ecis/app/data/graphql_common_api.dart';

import 'package:flutter/material.dart';

import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';

import 'package:ecis/app/modules/home/data/quary/reports__quary.dart';

import 'package:get/get.dart';

class HomeController extends GetxController with SingleGetTickerProviderMixin {
  final count = 0.obs;

  void increment() => count.value++;

  late TabController tabController;

  @override
  void onInit() {
    super.onInit();

    tabController = TabController(length: 3, vsync: this);

    fetchReports();
  }

  RxList<CorruptionReportsModel> allList =
      List<CorruptionReportsModel>.of([]).obs;

  GraphQLCommonApi graphQLCommonApi = GraphQLCommonApi();

  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);

  RxList<CorruptionReportsModel> corruptionReportsModelClosed =
      List<CorruptionReportsModel>.of([]).obs;

  RxList<CorruptionReportsModel> corruptionReportsModelPending =
      List<CorruptionReportsModel>.of([]).obs;

  RxList<CorruptionReportsModel> corruptionReportsModelInprogress =
      List<CorruptionReportsModel>.of([]).obs;

  fetchReports() async {
    networkStatus.value = NetworkStatus.LOADING;

    try {
      final result =
          await graphQLCommonApi.query(GetReportQuery.getreport(), {});

      if (result != null) {
        allList.value = (result['my_reports'] as List)
            .map((e) => CorruptionReportsModel.fromJson(e))
            .toList();

        corruptionReportsModelClosed.value =
            allList.where((element) => element.status == "CLOSED").toList();

        corruptionReportsModelPending.value =
            allList.where((element) => element.status == "PENDING").toList();

        corruptionReportsModelInprogress.value = allList
            .where((element) => element.status == "IN_PROGRESS")
            .toList();

        networkStatus.value = NetworkStatus.SUCCESS;

        // countLabours.value = getlabour.value.length;
      }
    } on Exception catch (e) {
      print(e);

      networkStatus.value = NetworkStatus.ERROR;
    }
  }

  List<Widget> featuredNews = [];

  List<String> images = [
    "https://images.unsplash.com/photo-1688989680825-0790dc6488fa?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
    "https://images.unsplash.com/photo-1664689528330-2d7ad01f8319?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=735&q=80",
    "https://images.unsplash.com/photo-1636910054073-ad228600476e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
    "https://images.unsplash.com/photo-1636910054073-ad228600476e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
  ];
}
