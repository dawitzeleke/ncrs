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
  const ReportDetailView({super.key, required this.model});

  final CorruptionReportsModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Report'.tr,
        title2: 'Status'.tr,
        showActions: true,
        showLeading: true,
        actionIcon: const SizedBox(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          child: Column(
            children: [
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
        ),
      ),
    );
  }

  Widget buildStatus(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => showUploadDialog(context),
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
                      Expanded(
                        child: Text(
                          "Report Placed".tr,
                          style: GoogleFonts.poppins(
                            color: CustomColors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: CustomSizes.font_12,
                          ),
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
          ListView.builder(
            scrollDirection: Axis.vertical,
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: model.corruptionReportStakeholders.length + 2,
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildFirstStaticTile();
              } else if (index ==
                  model.corruptionReportStakeholders.length + 1) {
                return _buildLastStaticTile();
              } else {
                return _buildDynamicTile(index - 1);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEventChild(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                color: CustomColors.white,
                fontWeight: FontWeight.bold,
                fontSize: CustomSizes.font_12,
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
          subtitle,
          style: GoogleFonts.poppins(
            color: CustomColors.white,
            decoration: TextDecoration.underline,
            decorationColor: CustomColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _buildFirstStaticTile() {
    return MyTimeLineTiles(
      isFirst: false,
      isLast: false,
      isPast: true,
      eventchild: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "The matter has reached the Federal Ethics and Anti-Corruption Commission of Ethiopia."
                .tr,
            style: GoogleFonts.poppins(
              color: CustomColors.white,
              fontWeight: FontWeight.bold,
              fontSize: CustomSizes.font_10,
            ),
          ),
          Text(
            "It is being investigated whether the suggestion is a crime of corruption."
                .tr,
            style: GoogleFonts.poppins(color: CustomColors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildLastStaticTile() {
    return MyTimeLineTiles(
      isFirst: false,
      isLast: true,
      isPast: model.status == "CLOSED",
      eventchild: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            getStatusText(model.status),
            style: GoogleFonts.poppins(
              color: CustomColors.white,
              fontWeight: FontWeight.bold,
              fontSize: CustomSizes.font_10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicTile(int index) {
    final stakeholder = model.corruptionReportStakeholders[index];
    return MyTimeLineTiles(
      isFirst: false,
      isLast: false,
      isPast: _isPast(stakeholder.stakeholder.code),
      eventchild: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _getDynamicTileText(stakeholder.stakeholder.code),
            style: GoogleFonts.poppins(
              color: CustomColors.white,
              fontWeight: FontWeight.bold,
              fontSize: CustomSizes.font_10,
            ),
          ),
          if (_requiresThankYouText(stakeholder.stakeholder.code))
            Text(
              "Thank you for your Report.".tr,
              style: GoogleFonts.poppins(color: CustomColors.white),
            ),
        ],
      ),
    );
  }

  String getStatusText(String status) {
    switch (status) {
      case "PENDING":
        return "Pending".tr;
      case "IN_PROGRESS":
        return "In progress".tr;
      case "CLOSED":
        return "Closed".tr;
      case "NON_CORRUPTION":
        return "NON CORRUPTION".tr;
      default:
        return "";
    }
  }

  bool _isPast(String code) {
    return code == "FEDERAL_POLICE" ||
        code == "MINISTRY_OF_JUSTICE" ||
        code == "PRIME_MINISTER_OFFICE";
  }

  String _getDynamicTileText(String code) {
    switch (code) {
      case "FEDERAL_POLICE":
        return "The suggestion has been received by the Ethiopian Federal Police and is under investigation."
            .tr;
      case "MINISTRY_OF_JUSTICE":
        return "The suggestion reached the Ministry of Justice A decision has been made."
            .tr;
      case "PRIME_MINISTER_OFFICE":
        return "The suggestion has been escalated to the Office of the Prime Minister."
            .tr;
      default:
        return "";
    }
  }

  bool _requiresThankYouText(String code) {
    return code == "MINISTRY_OF_JUSTICE" || code == "PRIME_MINISTER_OFFICE";
  }

  void showUploadDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ReportDialogFile(
          title: 'Report Detail'.tr,
          id: model.id,
          responsible_person: model.responsiblePerson,
          institution_name: model.institutionName,
          description: model.description,
        );
      },
    );
  }
}
