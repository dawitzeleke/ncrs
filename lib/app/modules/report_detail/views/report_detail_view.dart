import 'package:ecis/app/common/appbar/customappbar.dart';

import 'package:ecis/app/common/timeline/timeline.dart';

import 'package:ecis/config/themes/app_theme.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../controllers/report_detail_controller.dart';

class ReportDetailView extends GetView<ReportDetailController> {
  const ReportDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: 'Report',
          title2: 'Status',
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
          buildStatus(),
        ],
      ),
    );
  }

  Widget buildStatus() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          MyTimeLineTiles(
            isFirst: true,
            isLast: false,
            isPast: true,
            eventchild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Report Placed",
                  style: GoogleFonts.poppins(
                    color: CustomColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: CustomSizes.font_14,
                  ),
                ),
                Text(
                  "your Corruption report is placed",
                  style: GoogleFonts.poppins(color: CustomColors.white),
                ),
              ],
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
                  "Ethiopian Federal Ethics and Anti-Corruption Commission",
                  style: GoogleFonts.poppins(
                    color: CustomColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: CustomSizes.font_14,
                  ),
                ),
                Text(
                  "Report reaches the Ethiopian Federal Ethics and Anti-Corruption Commission",
                  style: GoogleFonts.poppins(color: CustomColors.white),
                ),
              ],
            ),
          ),
          MyTimeLineTiles(
            isFirst: false,
            isLast: true,
            isPast: false,
            eventchild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pending",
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
}
