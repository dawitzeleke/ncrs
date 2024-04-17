import 'package:ecis/app/data/enums.dart';


import 'package:ecis/app/data/graphql_common_api.dart';


import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';


import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';


import 'package:ecis/app/modules/home/data/quary/reports__quary.dart';


import 'package:get/get.dart';


class HomeController extends GetxController {

  final count = 0.obs;


  final PagingController<int, CorruptionReportsModel> pagingControllerJob =

      PagingController(firstPageKey: 0);


  void increment() => count.value++;


  @override

  void onInit() {

    super.onInit();


    pagingControllerJob.addPageRequestListener(

      (pageKey) {

        fetchReports(pageKey);

      },

    );

  }


  GraphQLCommonApi graphQLCommonApi = GraphQLCommonApi();


  Rx<NetworkStatus> networkStatus = Rx(NetworkStatus.IDLE);


  RxList<CorruptionReportsModel> corruptionReportsModel =

      List<CorruptionReportsModel>.of([]).obs;


  fetchReports(int pageKey) async {

    networkStatus.value = NetworkStatus.LOADING;


    try {

      final result = await graphQLCommonApi.query(

          GetReportQuery.getreport(

            10,

            pageKey,

          ),

          {});


      if (result != null) {

        corruptionReportsModel.value =
            (result['corruption_reports']["data"] as List)
                .map((e) => CorruptionReportsModel.fromJson(e))
                .toList();


        networkStatus.value = NetworkStatus.SUCCESS;


        final isLastPage = corruptionReportsModel.length < 10;


        if (isLastPage) {

          pagingControllerJob.appendLastPage(corruptionReportsModel);

        } else {

          final nextPageKey = pageKey + 1;


          pagingControllerJob.appendPage(

            corruptionReportsModel,

            nextPageKey,

          );

        }


        // countLabours.value = getlabour.value.length;

      }

    } on Exception catch (e) {

      print(e);


      networkStatus.value = NetworkStatus.ERROR;

    }

  }

}

