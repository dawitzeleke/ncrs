import 'package:ecis/app/modules/create_report/views/widget/subtype_listview.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:cached_network_image/cached_network_image.dart';

class GridViewCardExample extends StatelessWidget {
  final List<String> cardTexts;

  GridViewCardExample({required this.cardTexts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 2.h,
            ),
            SizedBox(
              width: 85.w,
              child: Text(
                'Select types of Corruptions',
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
                'your report will remain anonymous throw out the process',
                style: GoogleFonts.poppins(
                  color: CustomColors.grey,
                  fontSize: CustomSizes.font_10,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: () {
                List<String> texts = [
                  'Abuse of power',
                  'Trade with no authority',
                  'Delaying the matter inappropriately',
                  'Use of power with no authority',
                  'working in an unfavorable manner',
                  'Improper licensing/approval'
                ];
                Get.to(SubTypeListView(
                  cardTexts: texts,
                ));
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: GridView.count(
                  crossAxisCount: 2, // Number of columns in the grid
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: List.generate(cardTexts.length, (index) {
                    return Card(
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
                            height: 15.h,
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
                          const SizedBox(height: 8), // Adjust spacing as needed
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              cardTexts[index],
                              style: GoogleFonts.poppins(
                                color: CustomColors.black,
                                fontSize: CustomSizes.font_11,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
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
        "Types of corruption",
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),
      leadingWidth: 15.w,
    );
  }
}
