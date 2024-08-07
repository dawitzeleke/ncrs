// ignore_for_file: must_be_immutable, deprecated_member_use

import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/app/modules/create_report/views/widget/types_grid_view.dart';
import 'package:ecis/app/modules/home/data/model/corruption_reports_model.dart';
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
      appBar: buildAppBar(),
      body: buildBody(),
      floatingActionButton: buildCustomFAB(context),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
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
          onPressed: controller.fetchReports,
          icon: Icon(
            Icons.refresh,
            color: CustomColors.primery,
            size: CustomSizes.icon_size_6,
          ),
        ),
        IconButton(
          onPressed: () => Get.toNamed(Routes.LANGUAGE),
          padding: const EdgeInsets.only(right: 5),
          icon: Icon(
            Icons.language,
            color: CustomColors.primery,
            size: CustomSizes.icon_size_6,
          ),
        ),
      ],
    );
  }

  Widget buildBody() {
    return Stack(
      children: [
        Column(
          children: [
            SizedBox(height: 2.h),
            buildBanner(),
            buildTabBar(),
            Expanded(child: buildTabBarView()),
          ],
        ),
        Obx(() => controller.networkStatus.value != NetworkStatus.LOADING
            ? const SizedBox()
            : const Center(child: CustomLoadingWidget()))
      ],
    );
  }

  TabBar buildTabBar() {
    return TabBar(
      controller: controller.tabController,
      tabAlignment: TabAlignment.center,
      isScrollable: true,
      labelStyle: GoogleFonts.poppins(
        fontSize: CustomSizes.font_10,
        color: CustomColors.primery,
      ),
      tabs: [
        buildTab('PENDING', Assets.icons.time, CustomColors.primery),
        buildTab('IN PROGRESS', Assets.icons.work, CustomColors.yellow),
        buildTab('CLOSED', Assets.icons.check, CustomColors.green),
        buildTab('NON CORRUPTION', Assets.icons.close, CustomColors.red),
      ],
    );
  }

  Tab buildTab(String text, String icon, Color color) {
    return Tab(
      text: text.tr,
      icon: SvgPicture.asset(
        icon,
        color: color,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: [
        buildFutureBuilder(
          controller.corruptionReportsModelPending,
          "There are no pending Report".tr,
        ),
        buildFutureBuilder(
          controller.corruptionReportsModelInprogress,
          "There are no Inprogress Report".tr,
        ),
        buildFutureBuilder(
          controller.corruptionReportsModelClosed,
          "There are no Closed Report".tr,
        ),
        buildFutureBuilder(
          controller.corruptionReportsModelNonCorruption,
          "There are no Non Corruption Report".tr,
        ),
      ],
    );
  }

  FutureBuilder<void> buildFutureBuilder(
      RxList<CorruptionReportsModel>? reportList, String noReportMessage) {
    return FutureBuilder<void>(
      future: Future.delayed(const Duration(seconds: 2)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return reportList!.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: DateGroup(list: reportList),
                )
              : buildReportButton(noReportMessage.tr);
        } else {
          return const Center(child: CustomLoadingWidget());
        }
      },
    );
  }

  Widget buildCustomFAB(BuildContext context) {
    return FloatingActionButton.extended(
      backgroundColor: CustomColors.primery,
      onPressed: () => Get.to(const GridViewCardExample()),
      label: Text(
        'Create Report'.tr,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w300,
          fontSize: CustomSizes.font_12 * 1.1,
          letterSpacing: 1.1,
          color: CustomColors.secondary,
        ),
      ),
      icon: const Icon(
        Icons.add,
        color: CustomColors.secondary,
      ),
    );
  }

  Widget buildReportButton(String message) {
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
            Text(
              message.tr,
              style: GoogleFonts.poppins(
                color: CustomColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBanner() {
    controller.featuredNews = controller.images.map((e) {
      return FeaturedNewsItem(
        imageUrl: e,
        newsDescription:
            'ከሙሰና የፀዳ የመንግስት ንብረት አስተዳደር ስርዓት ለማስፈን የህግ ማዕቀፎች ላይ አተኩሮ መስራት ይገባል - ምክትል ኮሚሽነር አሰፋ ቶላ',
        date: 'Apr 19',
        locationCity: 'Addis Ababa',
      );
    }).toList();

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
