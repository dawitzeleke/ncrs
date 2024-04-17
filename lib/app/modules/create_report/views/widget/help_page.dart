// ignore: unused_import
import 'package:ecis/app/common/appbar/customappbar.dart';
import 'package:ecis/app/modules/create_report/controllers/create_report_controller.dart';
import 'package:ecis/app/modules/create_report/views/widget/tem_faq.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class HelpView extends StatefulWidget {
  const HelpView({super.key});

  @override
  State<HelpView> createState() => _MyOrderViewState();
}

class _MyOrderViewState extends State<HelpView> {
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
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 2.h,
            ),
            SizedBox(
              width: 85.w,
              child: Text(
                'According to the Proclamation No. 881/2007 issued to regulate the crimes of corruption, the list of the provisions of the crime of corruption:-'
                    .tr,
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
              height: 2.h,
            ),
            Expanded(child: buildFaqList()

                //child: buildEmptyFaq(),
                ),
          ],
        ),
      ),
    );
  }

  ListView buildFaqList() {
    return ListView.separated(
      separatorBuilder: (context, index) => const Divider(
        height: 1.0,
      ),
      itemCount: controller.data.length,
      itemBuilder: (context, index) {
        // Build your list item here using the data from the 'data' list
        return ItemFaq(
          title: controller.data[index]['question'],
          subtitle: controller.data[index].isEmpty
              ? controller.data[index]['answer']
              : [],
        );
      },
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
            Icons.language,
            size: CustomSizes.icon_size_6,
            color: CustomColors.primery,
          ),
          onPressed: (() {
            Get.toNamed(Routes.LANGUAGE);
          }),
        ),
      ],
      title: Text(
        "Help Page".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),
      leadingWidth: 15.w,
    );
  }

  // buildEmptyFaq() {
  //   return Container(
  //     color: CustomColors.lightWhite,
  //     width: double.infinity,
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         Text(
  //           "No registered FAQ yet",
  //           style: AppTextStyles.titleBold.copyWith(
  //             color: CustomColors.grayDark,
  //           ),
  //         ),
  //         SizedBox(
  //           height: AppSizes.mp_v_1 / 2,
  //         ),
  //         Text(
  //           "Hold on a minute, please.",
  //           style: AppTextStyles.bodySmallRegular.copyWith(
  //             color: CustomColors.grayDefault,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
