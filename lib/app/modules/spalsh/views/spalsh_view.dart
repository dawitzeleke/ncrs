import 'package:ecis/app/modules/spalsh/controllers/spalsh_controller.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:upgrader/upgrader.dart';
import 'package:sizer/sizer.dart';

class SpalshView extends GetView<SplashController> {
  const SpalshView({super.key});

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      dialogStyle: UpgradeDialogStyle.material, // Use material dialog style
      upgrader: Upgrader(
        durationUntilAlertAgain: const Duration(days: 1), // Customize as needed
        storeController: UpgraderStoreController(
          onAndroid: () => UpgraderPlayStore(),
          oniOS: () =>
              UpgraderAppcastStore(appcastURL: 'your_appcast_url_here'),
        ),
      ),
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Center(
                child: Container(
                    decoration: const BoxDecoration(
                        gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                CustomColors.white,
                CustomColors.lightWhite,
              ],
            )))),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Text(
                    //   "EFPApp".tr,
                    //   style: GoogleFonts.poppins(
                    //     fontWeight: FontWeight.w300,
                    //     fontSize: CustomSizes.font_12 * 1.1,
                    //     letterSpacing: 1.1,
                    //     color: const Color(0xff949494),
                    //   ),
                    // ),
                    SizedBox(
                      height: 2.h,
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            width: 25.h,
                            height: 25.h,
                            Assets.images.logo.path,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 3.h),
                    CircularProgressIndicator(
                      color: CustomColors.secondary.withOpacity(0.7),
                    ), // Circular progress indicator
                  ],
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  controller.copywrite,
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w300,
                      fontSize: CustomSizes.font_12 * 1.1,
                      letterSpacing: 1.1,
                      color: CustomColors.primery),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
