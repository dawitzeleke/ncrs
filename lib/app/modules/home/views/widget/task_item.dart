import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:timeago/timeago.dart' as timeago;

class TaskItem extends StatelessWidget {
  const TaskItem({
    super.key,
    required this.model,
  });

  final CorruptionReportsModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CustomColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: CustomColors.grey.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            spreadRadius: 2,
            blurRadius: 6,
            color: CustomColors.grey.withOpacity(0.2),
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: CustomSizes.hSize4,
              vertical: CustomSizes.vSize2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.reportCategory?.name ?? "",
                      style: GoogleFonts.robotoSerif(
                        fontSize: CustomSizes.fSize12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: CustomSizes.hSize10,
                      width: CustomSizes.hSize12,
                      child: Image.asset(
                        Assets.images.logo.path,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.business,
                      size: CustomSizes.hSize6 * 0.8,
                      color: CustomColors.black,
                    ),
                    SizedBox(width: 1.w),
                    SizedBox(
                      width: 40.w,
                      child: Text(
                        model.institutionName,
                        maxLines: 2,
                        overflow: TextOverflow.fade,
                        style: GoogleFonts.poppins(
                          fontSize: CustomSizes.fSize10,
                          color: CustomColors.primery.withOpacity(0.9),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
              ],
            ),
          ),
          const Divider(
            height: 1,
            thickness: 1.1,
            color: CustomColors.appLightBlue,
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    color: model.status != "CLOSED"
                        ? CustomColors.yellow
                        : CustomColors.green,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      getText(model.status),
                      style: GoogleFonts.poppins(
                        color: model.status != "CLOSED"
                            ? CustomColors.black
                            : CustomColors.white,
                        fontSize: CustomSizes.font_10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      convertToTimeAgo(model.createdAt.toString()),
                      style: GoogleFonts.robotoSerif(
                        fontSize: CustomSizes.fSize10,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.arrow_circle_right_sharp,
                      size: CustomSizes.hSize6 * 0.8,
                      color: CustomColors.black,
                    ),
                    SizedBox(width: CustomSizes.hSize4 * 0.8),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String convertToTimeAgo(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    return timeago.format(dateTime);
  }

  String getText(String status) {
    if (status == "PENDING") {
      return "Pending".tr;
    } else if (status == "IN_PROGRESS") {
      return "In progress".tr;
    } else if (status == "CLOSED") {
      return "Closed".tr;
    } else if (status == "NON_CORRUPTION") {
      return "NON CORRUPTION".tr;
    }
    return "";
  }
}
