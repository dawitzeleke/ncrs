// ignore_for_file: must_be_immutable

import 'package:ecis/app/modules/create_report/controllers/create_report_controller.dart';
import 'package:ecis/app/modules/create_report/data/model/all_report_categories_model.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

class SubTypeListView extends StatefulWidget {
  final List<ChildCategory> cardTexts;

  SubTypeListView({super.key, required this.cardTexts});

  late List<bool> termCheckedList;
  @override
  State<SubTypeListView> createState() => _MyOrderViewState();
}

class _MyOrderViewState extends State<SubTypeListView> {
  late CreateReportController controller;

  @override
  void initState() {
    controller = Get.put(CreateReportController());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      backgroundColor: CustomColors.white,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            SizedBox(
              height: 1.h,
            ),

            buildAdditionalCard(),
            // Spacer(),
          ],
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: CustomColors.white,
      elevation: 0,
      //automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          size: CustomSizes.icon_size_6,
          color: CustomColors.primery,
        ),
        onPressed: (() {
          Get.back();
        }),
      ),
      centerTitle: true,
      title: Text(
        "List of corruptions".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),
      leadingWidth: 15.w,
    );
  }

  Widget buildAdditionalCard() {
    return GestureDetector(
      onTap: () {
        // controller.toggleTerm(index);
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 85.w,
              child: Text(
                'Select list of Corruptions'.tr,
                style: GoogleFonts.poppins(
                  color: CustomColors.primery,
                  fontWeight: FontWeight.bold,
                  fontSize: CustomSizes.font_12,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            SizedBox(
              width: 85.w,
              child: Text(
                'your report will remain anonymous throughout the process'.tr,
                style: GoogleFonts.poppins(
                  color: CustomColors.grey,
                  fontSize: CustomSizes.font_10,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: 2.h),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.cardTexts.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    controller.reportCategoriesId = widget.cardTexts[index].id;
                    Get.toNamed(
                      Routes.CREATE_REPORT,
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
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
                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.center, // Keep vertical centering
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(
                              8.0), // Padding around the icon
                          child: Icon(
                            Icons.receipt,
                            size: CustomSizes.hSize8 * 0.8,
                            color: CustomColors.primery.withOpacity(0.7),
                          ),
                        ),
                        SizedBox(
                          width: 65.w,
                          child: Text(
                            widget.cardTexts[index].name,
                            style: GoogleFonts.poppins(
                              fontSize: 13.sp,
                              color: CustomColors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            textAlign:
                                TextAlign.start, // Align text to the left
                          ),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(
                              8.0), // Padding around the icon
                          child: Icon(
                            size: CustomSizes.hSize8 * 0.8,
                            Icons.arrow_circle_right_rounded,
                            color: CustomColors.primery,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
