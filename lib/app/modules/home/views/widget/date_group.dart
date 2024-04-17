import 'package:ecis/app/modules/home/controllers/home_controller.dart';
import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';
import 'package:ecis/app/modules/home/views/widget/report_detail_view.dart';
import 'package:ecis/app/modules/home/views/widget/task_item.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DateGroup extends StatelessWidget {
  const DateGroup({
    Key? key,
    this.controller,
  }) : super(key: key);

  final HomeController? controller;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => const Divider(
        height: 1.0,
      ),
      itemCount: controller!.corruptionReportsModel.length,
      itemBuilder: (context, index) {
        var item = controller!.corruptionReportsModel[index];
        // Build your list item here using the data from the 'data' list
        return _buildTaskItem(
          model: item,
        );
      },
    );
  }

  _buildTaskItem({required CorruptionReportsModel model}) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GestureDetector(
        onTap: () {
          Get.to(ReportDetailView(
            model: model,
          ));
        },
        child: Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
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
      ),
    );
  }
}
