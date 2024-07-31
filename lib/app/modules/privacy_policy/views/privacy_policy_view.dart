import 'package:ecis/config/themes/app_theme.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../controllers/privacy_policy_controller.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  PrivacyPolicyView({super.key});

  final WebViewController webViewController = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setBackgroundColor(const Color(0x00000000))
    ..setNavigationDelegate(
      NavigationDelegate(
        onProgress: (int progress) {
          // Update loading bar.
        },
        onPageStarted: (String url) {},
        onPageFinished: (String url) {},
        onHttpError: (HttpResponseError error) {},
        onWebResourceError: (WebResourceError error) {},
        onNavigationRequest: (NavigationRequest request) {
          if (request.url.startsWith('https://www.youtube.com/')) {
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ),
    )
    ..loadRequest(Uri.parse('https://feac-ncrs.github.io/NCRS-App/'));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Center(
        // child: Text(
        //   "",
        //   style: TextStyle(fontSize: 20),
        // ),
        child: WebViewWidget(controller: webViewController),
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
            Icons.language,
            size: CustomSizes.icon_size_6,
            color: CustomColors.primery,
          ),
          onPressed: (() {
            // Get.toNamed(Routes.LANGUAGE);
          }),
        ),
      ],

      title: Text(
        "Privacy Policy".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),

      leadingWidth: 15.w,
    );
  }
}
