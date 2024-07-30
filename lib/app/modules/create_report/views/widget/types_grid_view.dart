import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/modules/create_report/controllers/create_report_controller.dart';
import 'package:ecis/app/modules/create_report/views/widget/help_page.dart';
import 'package:ecis/app/modules/create_report/views/widget/subtype_listview.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class GridViewCardExample extends StatefulWidget {
  const GridViewCardExample({Key? key}) : super(key: key);

  @override
  State<GridViewCardExample> createState() => _MyOrderViewState();
}

class _MyOrderViewState extends State<GridViewCardExample> {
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
      body: Obx(
        () => controller.networkStatus.value == NetworkStatus.LOADING
            ? const Center(child: CustomLoadingWidget())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 2.h,
                    ),
                    SizedBox(
                      width: 85.w,
                      child: Text(
                        'Select types of Corruptions'.tr,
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
                        'your report will remain anonymous throughout the process'
                            .tr,
                        style: GoogleFonts.poppins(
                          color: CustomColors.grey,
                          fontSize: CustomSizes.font_10,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: GridView.count(
                        crossAxisCount: 2, // Number of columns in the grid
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: List.generate(
                            controller.reportCategorieModel.length, (index) {
                          var report = controller.reportCategorieModel[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(SubTypeListView(
                                cardTexts: report.childCategories,
                              ));
                            },
                            child: Card(
                              color: CustomColors.white,
                              elevation: 0,
                              clipBehavior: Clip.hardEdge,
                              shadowColor: CustomColors.grey.withOpacity(0.2),
                              shape: Border.all(
                                color: CustomColors.grey.withOpacity(0.2),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 26.w,
                                    height: 12.h,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.asset(
                                        width: 25.h,
                                        height: 25.h,
                                        Assets.images.logo.path,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                      height: 8), // Adjust spacing as needed
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      report.name.tr,
                                      style: GoogleFonts.poppins(
                                        color: CustomColors.black,
                                        fontSize: CustomSizes.font_11,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    )
                  ],
                ),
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

      actions: [
        IconButton(
          icon: Icon(
            Icons.help,
            size: CustomSizes.icon_size_6,
            color: CustomColors.primery,
          ),
          onPressed: (() {
            Get.to(const HelpView());
          }),
        ),
      ],
      title: Text(
        "Types of corruption".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),
      leadingWidth: 15.w,
    );
  }
}
