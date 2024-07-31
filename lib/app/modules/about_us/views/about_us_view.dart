import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/config/utils/externalUrls.dart';

import 'package:ecis/gen/assets.gen.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../controllers/about_us_controller.dart';

class AboutUsView extends GetView<AboutUsController> {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey.shade100,
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: buildAppBar(),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              ProfileHeader(
                title: "NCRS".tr,
                subtitle: "National Corruption Crime Reporting System".tr,
                actions: <Widget>[
                  MaterialButton(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    elevation: 0,
                    child: const Icon(Icons.edit),
                    onPressed: () {},
                  )
                ],
              ),
              const SizedBox(height: 10.0),
              const UserInfo(),
            ],
          ),
        ));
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
        "About us".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),

      leadingWidth: 15.w,
    );
  }
}

class UserInfo extends StatelessWidget {
  const UserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.only(left: 18.0, bottom: 4.0),
            alignment: Alignment.topLeft,
            child: Text(
              "Information".tr,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          Card(
            child: Container(
              alignment: Alignment.topLeft,
              padding: const EdgeInsets.all(15),
              child: Column(
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      ...ListTile.divideTiles(
                        color: Colors.grey,
                        tiles: [
                          ListTile(
                            onTap: () {
                              openLink(
                                  "https://maps.app.goo.gl/oiU3mF5RnKXQECQu6");
                            },
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            leading: const Icon(
                              Icons.my_location,
                              color: CustomColors.primery,
                            ),
                            title: Text(
                              "Location".tr,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              "የኢትዮዺያ ልማት ባንክ ላይ | ካዛንቺስ",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.normal,
                                  color: CustomColors.grey),
                            ),
                          ),
                          ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            // leading: const Icon(
                            //   Icons.email,
                            //   color: CustomColors.primery,
                            // ),
                            title: Text(
                              "Email".tr,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              children: [
                                const SizedBox(
                                  height: 10.0,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.email,
                                      color: CustomColors.primery,
                                    ),
                                    const SizedBox(
                                      width: 10.0,
                                    ),
                                    Expanded(
                                      child: Text(
                                        "samuelfeacethiopia@gmail.com",
                                        style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.normal,
                                            color: CustomColors.grey),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        openLink(
                                            "mailto:samuelfeacethiopia@gmail.com");
                                      },
                                      child: const Icon(
                                        Icons.open_in_new,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 20.0,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.email,
                                      color: CustomColors.primery,
                                    ),
                                    const SizedBox(
                                      width: 10.0,
                                    ),
                                    Expanded(
                                      child: Text(
                                        "Ethiopian.corruption@feacc.gov.et",
                                        style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.normal,
                                            color: CustomColors.grey),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        openLink(
                                            "mailto:Ethiopian.corruption@feacc.gov.et");
                                      },
                                      child: const Icon(
                                        Icons.open_in_new,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ListTile(
                            onTap: () {
                              openPhoneCaller("0904050425");
                            },
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            leading: const Icon(
                              Icons.phone,
                              color: CustomColors.primery,
                            ),
                            title: Text(
                              "Phone number".tr,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              "0904050425",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.normal,
                                  color: CustomColors.grey),
                            ),
                          ),
                          ListTile(
                            onTap: () {
                              print("object");
                              openLink("https://www.feacc.gov.et/");
                            },
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            leading: const Icon(
                              Icons.travel_explore_outlined,
                              color: CustomColors.primery,
                            ),
                            title: Text(
                              "website".tr,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              "www.feacc.gov.et",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.normal,
                                  color: CustomColors.grey),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  final String title;

  final String? subtitle;

  final List<Widget>? actions;

  const ProfileHeader(
      {super.key, required this.title, this.subtitle, this.actions});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 10.h),
      child: Column(
        children: <Widget>[
          Image.asset(
            width: 25.h,
            height: 25.h,
            Assets.images.logo.path,
            fit: BoxFit.contain,
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 5.0),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
              child: Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ]
        ],
      ),
    );
  }
}

class Avatar extends StatelessWidget {
  final ImageProvider<dynamic> image;

  final Color borderColor;

  final Color? backgroundColor;

  final double radius;

  final double borderWidth;

  const Avatar(
      {Key? key,
      required this.image,
      this.borderColor = Colors.grey,
      this.backgroundColor,
      this.radius = 30,
      this.borderWidth = 5})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius + borderWidth,
      backgroundColor: borderColor,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
        child: CircleAvatar(
          radius: radius - borderWidth,
          backgroundImage: image as ImageProvider<Object>?,
        ),
      ),
    );
  }
}
