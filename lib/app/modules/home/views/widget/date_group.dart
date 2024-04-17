import 'package:ecis/app/modules/home/controllers/home_controller.dart';
import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';
import 'package:ecis/app/modules/home/views/widget/task_item.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:sizer/sizer.dart';

class DateGroup extends StatelessWidget {
  const DateGroup({
    Key? key,
    this.controller,
  }) : super(key: key);

  final HomeController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Report Page'.tr,
          style: GoogleFonts.robotoSerif(
            fontSize: CustomSizes.fSize16,
            color: CustomColors.primery,
          ),
        ),
        SizedBox(height: CustomSizes.vSize1),
        const Divider(
          height: 1,
          thickness: 1.1,
          color: CustomColors.appLightBlue,
        ),
        SizedBox(height: CustomSizes.vSize2),
        SizedBox(
          height: 100.h,
          child: Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                Future.sync(() => controller!.pagingControllerJob.refresh());
              },
              triggerMode: RefreshIndicatorTriggerMode.anywhere,
              displacement: 250,
              backgroundColor: CustomColors.primery,
              color: Colors.white,
              strokeWidth: 3,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: PagedListView<int, CorruptionReportsModel>.separated(
                  pagingController: controller!.pagingControllerJob,
                  padding: EdgeInsets.zero,
                  builderDelegate:
                      PagedChildBuilderDelegate<CorruptionReportsModel>(
                    animateTransitions: true,
                    // [transitionDuration] has a default value of 250 milliseconds.
                    transitionDuration: const Duration(milliseconds: 500),
                    itemBuilder: (context, item, index) {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: _buildTaskItem(
                          model: item,
                        ),
                      );
                    },

                    noItemsFoundIndicatorBuilder: (context) {
                      return const SizedBox();
                    },
                    newPageProgressIndicatorBuilder: (context) {
                      return Container(
                        color: CustomColors.primery,
                        padding:
                            EdgeInsets.symmetric(vertical: CustomSizes.mp_v_2),
                        child: const Center(
                            child: CircularProgressIndicator(
                          color: CustomColors.primery,
                        )),
                      );
                    },
                    firstPageProgressIndicatorBuilder: (context) {
                      return Container(
                        padding:
                            EdgeInsets.symmetric(vertical: CustomSizes.mp_v_2),
                        child: const Center(
                            child: CircularProgressIndicator(
                          color: CustomColors.primery,
                        )),
                      );
                    },
                    noMoreItemsIndicatorBuilder: (context) {
                      return const SizedBox(
                        height: 5,
                      );
                    },
                    newPageErrorIndicatorBuilder: (context) {
                      return const SizedBox();
                    },
                    firstPageErrorIndicatorBuilder: (context) {
                      return const SizedBox();
                    },
                  ),
                  separatorBuilder: (BuildContext context, int index) {
                    return const Divider(
                      color: CustomColors.secondary,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  _buildTaskItem({required CorruptionReportsModel model}) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          
          Routes.REPORT_DETAIL,
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  '08 AM',
                  style: GoogleFonts.robotoSerif(
                    fontSize: CustomSizes.fSize12,
                  ),
                ),
                Text(
                  'SUNDAY',
                  style: GoogleFonts.robotoSerif(
                    fontSize: CustomSizes.fSize12,
                  ),
                ),
              ],
            ),
            SizedBox(width: CustomSizes.hSize6),
            Expanded(
              child: Column(
                children: [
                  SizedBox(height: CustomSizes.vSize1 * 0.8),
                  TaskItem(model: model),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
