import 'package:ecis/app/modules/home/views/widget/task_item.dart';
import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DateGroup extends StatelessWidget {
  const DateGroup({super.key});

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
        _buildTaskItem(),
        SizedBox(height: CustomSizes.vSize2),
        _buildTaskItem(),
        SizedBox(height: CustomSizes.vSize2),
        _buildTaskItem(),
        SizedBox(height: CustomSizes.vSize2),
        _buildTaskItem(),
      ],
    );
  }

  _buildTaskItem() {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.REPORT_DETAIL);
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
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
                const TaskItem(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
