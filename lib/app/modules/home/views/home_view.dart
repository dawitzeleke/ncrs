// ignore_for_file: must_be_immutable, deprecated_member_use

import 'package:ecis/app/common/appbar/customappbar.dart';
import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';

import 'package:ecis/app/modules/create_report/views/widget/types_grid_view.dart';

import 'package:ecis/app/modules/home/views/widget/date_group.dart';
import 'package:ecis/app/modules/home/views/widget/featured_news_item.dart';
import 'package:ecis/app/modules/home/views/widget/news_carousel_slider.dart';

import 'package:ecis/app/routes/app_pages.dart';

import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../controllers/home_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late HomeController controller;

  @override
  void initState() {
    controller = Get.put(HomeController());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.white,
      appBar: AppBar(
        backgroundColor: CustomColors.white,
        elevation: 10,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Welcome'.tr,
          style: GoogleFonts.robotoSerif(
            color: CustomColors.primery,
            fontSize: CustomSizes.font_16,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              controller.fetchReports();
            },
            icon: Icon(
              Icons.refresh,
              color: CustomColors.primery,
              size: CustomSizes.icon_size_6,
            ),
          ),
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.LANGUAGE);
            },
            padding: EdgeInsets.only(right: 5),
            icon: Icon(
              Icons.language,
              color: CustomColors.primery,
              size: CustomSizes.icon_size_6,
            ),
          ),
        ],
      ),

      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 2.h,
              ),
              __buildBanner(),
              TabBar(
                controller: controller.tabController,
                tabAlignment: TabAlignment.center,
                isScrollable: true,
                labelStyle: GoogleFonts.poppins(
                    fontSize: CustomSizes.font_10, color: CustomColors.primery),
                tabs: [
                  Tab(
                      text: 'PENDING'.tr,
                      icon: SvgPicture.asset(
                        Assets.icons.time,
                        color: CustomColors.primery,
                        fit: BoxFit.contain,
                      )),
                  Tab(
                      text: 'IN PROGRESS'.tr,
                      icon: SvgPicture.asset(
                        Assets.icons.work,
                        color: CustomColors.yellow,
                        fit: BoxFit.contain,
                      )),
                  Tab(
                      text: 'CLOSED'.tr,
                      icon: SvgPicture.asset(
                        Assets.icons.check,
                        color: CustomColors.green,
                        fit: BoxFit.contain,
                      )),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: controller.tabController,
                  children: [
                    FutureBuilder<void>(
                      future: Future.delayed(const Duration(seconds: 2)),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          // Check for data availability after the delay
                          if (controller
                              .corruptionReportsModelPending.isNotEmpty) {
                            // Data is available, show DateGroup
                            return Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: DateGroup(
                                  list:
                                      controller.corruptionReportsModelPending),
                            );
                          } else {
                            // No data, show text
                            return buildReportButton(
                                "There are no pending Report".tr);
                          }
                        } else {
                          // Still waiting for data, show loading
                          return const Center(child: CustomLoadingWidget());
                        }
                      },
                    ),
                    FutureBuilder<void>(
                      future: Future.delayed(const Duration(seconds: 2)),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          // Check for data availability after the delay
                          if (controller
                              .corruptionReportsModelInprogress.isNotEmpty) {
                            // Data is available, show DateGroup
                            return Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: DateGroup(
                                    list: (controller
                                        .corruptionReportsModelInprogress)));
                          } else {
                            // No data, show text
                            return buildReportButton(
                                "There are no Inprogress Report".tr);
                          }
                        } else {
                          // Still waiting for data, show loading
                          return const Center(child: CustomLoadingWidget());
                        }
                      },
                    ),
                    FutureBuilder<void>(
                      future: Future.delayed(const Duration(seconds: 2)),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          // Check for data availability after the delay
                          if (controller
                              .corruptionReportsModelClosed.isNotEmpty) {
                            // Data is available, show DateGroup
                            return Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: DateGroup(
                                  list:
                                      controller.corruptionReportsModelClosed),
                            );
                          } else {
                            // No data, show text
                            return buildReportButton(
                                "There are no closed Report".tr);
                          }
                        } else {
                          // Still waiting for data, show loading
                          return const Center(child: CustomLoadingWidget());
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          Obx(() => controller.networkStatus.value != NetworkStatus.LOADING
              ? const SizedBox()
              : const Center(child: CustomLoadingWidget()))
        ],
      ),
      floatingActionButton: buildCustomFAB(context), // Add custom FAB
    );
  }

  Widget buildCustomFAB(BuildContext context) {
    const Color backgroundColor = CustomColors.primery;

    onPressed() =>
        Get.to(const GridViewCardExample()); // Replace with desired action

    return FloatingActionButton.extended(
      backgroundColor: backgroundColor,
      onPressed: onPressed,
      label: Text(
        'Create Report'.tr,
        style: GoogleFonts.poppins(
            fontWeight: FontWeight.w300,
            fontSize: CustomSizes.font_12 * 1.1,
            letterSpacing: 1.1,
            color: CustomColors.secondary),
      ),
      icon: const Icon(
        Icons.add,
        color: CustomColors.secondary,
      ),
    );
  }

  Widget buildReportButton(String s) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Assets.icons.empty,
              width: CustomSizes.icon_size_12,
            ),
            SizedBox(height: 2.h),
            Text(s.tr,
                style: GoogleFonts.poppins(
                  color: CustomColors.grey,
                )),
          ],
        ),
      ),
    );
  }

  __buildBanner() {
    controller.featuredNews = controller.images
        .map(
          (e) => FeaturedNewsItem(
            imageUrl: e,
            newsDescription:
                'ከሙሰና የፀዳ የመንግስት ንብረት አስተዳደር ስርዓት ለማስፈን የህግ ማዕቀፎች ላይ አተኩሮ መስራት ይገባል - ምክትል ኮሚሽነር አሰፋ ቶላ',
            date: 'Apr 19',
            locationCity: 'Addis Ababa',
          ),
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        BannerCarouselSlider(
          items: controller.featuredNews,
          showIndicator: true,
        ),
      ],
    );
  }
}
