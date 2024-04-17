import 'package:ecis/app/data/enums.dart';


import 'package:ecis/app/data/graphql_common_api.dart';


import 'package:flutter/material.dart';


import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';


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


  GraphQLCommonApi graphQLCommonApi = GraphQLCommonApi();


  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);


  RxList<CorruptionReportsModel> corruptionReportsModel =

      List<CorruptionReportsModel>.of([]).obs;


  fetchReports() async {

    networkStatus.value = NetworkStatus.LOADING;


    try {

      final result = await graphQLCommonApi

          .query(GetReportQuery.getreport("NOT_ASSIGNED"), {});


      if (result != null) {

        corruptionReportsModel.value = (result['my_reports'] as List)

            .map((e) => CorruptionReportsModel.fromJson(e))

            .toList();


        networkStatus.value = NetworkStatus.SUCCESS;


        // countLabours.value = getlabour.value.length;

      }

    } on Exception catch (e) {

      print(e);


      networkStatus.value = NetworkStatus.ERROR;

    }

  }

}

