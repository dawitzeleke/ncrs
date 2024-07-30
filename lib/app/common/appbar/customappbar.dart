import 'package:ecis/app/routes/app_pages.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String title2;
  final VoidCallback? routeName;
  final bool showLeading;
  final bool showActions;
  final Widget? actionIcon;
  final String? logo;
  final bool? stoppop;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.title2,
    this.routeName,
    this.showLeading = true,
    this.showActions = false,
    this.actionIcon,
    this.logo,
    this.stoppop,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: CustomColors.white,
      elevation: 10,
      automaticallyImplyLeading: false,
      centerTitle: true,
      leading: showLeading
          ? IconButton(
              onPressed: () {
                stoppop == true ? _showAreYouSureDialog(context) : Get.back();
              },
              padding: EdgeInsets.only(left: CustomSizes.mp_w_3),
              icon: Icon(
                Icons.arrow_back,
                color: CustomColors.primery,
                size: CustomSizes.icon_size_6,
              ),
            )
          : null,
      title: logo == null
          ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.robotoSerif(
                        color: CustomColors.primery,
                        fontSize: CustomSizes.font_16,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                  Expanded(
                    child: Text(
                      title2,
                      style: GoogleFonts.robotoSerif(
                        color: CustomColors.grey,
                        fontSize: CustomSizes.font_16,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Image.asset(
              logo!,
              height: 15.h,
              width: 55.w,
              fit: BoxFit.contain,
            ),
      actions: showActions
          ? [
              IconButton(
                  onPressed: routeName,
                  padding: EdgeInsets.only(right: CustomSizes.mp_w_3),
                  icon: actionIcon!),
            ]
          : [],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _showAreYouSureDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(
            child: Column(
              children: [
                Text(
                  "Are you sure You want to exit ",
                  style: GoogleFonts.robotoSerif(),
                ),
              ],
            ),
          ),
          actions: [
            GestureDetector(
              onTap: () {
                Navigator.of(context)
                    .pop(false); // Return false if cancel is pressed
              },
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.symmetric(vertical: 5),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 5.h,
                width: 25.w,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      CustomColors.primery,
                      CustomColors.primery,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(22)),
                ),
                child: Center(
                  child: Text(
                    "Cancel".tr,
                    style: GoogleFonts.robotoSerif(
                      color: CustomColors.white,
                    ),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                Get.offNamedUntil(Routes.MAIN_PAGE, (route) => true);
              },
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.symmetric(vertical: 5),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 5.h,
                width: 25.w,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      CustomColors.red,
                      CustomColors.red,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(22)),
                ),
                child: Center(
                  child: Text(
                    "Yes".tr,
                    style: GoogleFonts.robotoSerif(
                      color: CustomColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
