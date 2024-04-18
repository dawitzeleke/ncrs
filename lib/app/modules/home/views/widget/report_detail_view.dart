import 'package:ecis/app/common/appbar/customappbar.dart';
import 'package:ecis/app/common/diloag/report_view_dilaog.dart';

import 'package:ecis/app/common/timeline/timeline.dart';
import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';

import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

class ReportDetailView extends StatelessWidget {
  const ReportDetailView({
    super.key,
    required this.model,
  });

  final CorruptionReportsModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: 'Report'.tr,
          title2: 'Status'.tr,
          showActions: true,
          showLeading: true,
          actionIcon: SizedBox()),
      body: Column(
        children: [
          SizedBox(
            height: 2.h,
          ),
          Text(
            'Your Report Status progress'.tr,
            style: GoogleFonts.robotoSerif(
              color: CustomColors.grey,
              fontSize: CustomSizes.font_14,
            ),
          ),
          buildStatus(context),
        ],
      ),
    );
  }

  Widget buildStatus(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              showUploadDialog(context);
            },
            child: MyTimeLineTiles(
              isFirst: true,
              isLast: false,
              isPast: true,
              eventchild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Report Placed".tr,
                        style: GoogleFonts.poppins(
                          color: CustomColors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: CustomSizes.font_14,
                        ),
                      ),
                      SvgPicture.asset(
                        Assets.icons.morecircle,
                        color: CustomColors.secondary,
                        width: CustomSizes.icon_size_8,
                      ),
                    ],
                  ),
                  Text(
                    "click here to view report".tr,
                    style: GoogleFonts.poppins(
                        color: CustomColors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: CustomColors.secondary),
                  ),
                ],
              ),
            ),
          ),
          MyTimeLineTiles(
            isFirst: false,
            isLast: false,
            isPast: true,
            eventchild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ethiopian Federal Ethics and Anti-Corruption Commission".tr,
                  style: GoogleFonts.poppins(
                    color: CustomColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: CustomSizes.font_14,
                  ),
                ),
                Text(
                  "Report reaches the Ethiopian Federal Ethics and Anti-Corruption Commission"
                      .tr,
                  style: GoogleFonts.poppins(color: CustomColors.white),
                ),
              ],
            ),
          ),
          MyTimeLineTiles(
            isFirst: false,
            isLast: true,
            isPast: model.status != "CLOSED" ? false : true,
            eventchild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  getText(model.status),
                  style: GoogleFonts.poppins(
                    color: CustomColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: CustomSizes.font_14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String getText(String status) {
    if (status == "PENDING") {
      return "Pending".tr;
    } else if (status == "IN_PROGRESS") {
      return "In progress".tr;
    } else if (status == "CLOSED") {
      return "Closed".tr;
    }
    return "";
  }

  void showUploadDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ReportDialogFile(
            title: 'Report Detail'.tr,
            responsible_person: model.responsiblePerson,
            institution_name: model.institutionName,
            description: model.description);
      },
    );
  }
}
