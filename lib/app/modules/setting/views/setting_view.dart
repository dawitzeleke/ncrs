import 'package:ecis/app/common/appbar/customappbar.dart';


import 'package:ecis/app/modules/logout/views/logout_view.dart';

import 'package:ecis/app/routes/app_pages.dart';


import 'package:ecis/config/themes/app_theme.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


import 'package:google_fonts/google_fonts.dart';


import 'package:sizer/sizer.dart';


import '../controllers/setting_controller.dart';


class SettingView extends StatefulWidget {

  const SettingView({super.key});


  @override

  State<SettingView> createState() => _MyOrderViewState();

}


class _MyOrderViewState extends State<SettingView> {

  late SettingController controller;


  @override

  void initState() {

    controller = Get.put(SettingController());


    super.initState();

  }


  @override

  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: CustomColors.white,

      appBar: CustomAppBar(

        title: ''.tr,

        title2: 'Settings'.tr,

        showActions: false,

        showLeading: false,

      ),

      body: Padding(

        padding: const EdgeInsets.all(12.0),

        child: ListView(

          children: [

            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.person,

              title: 'Account'.tr,

              subtitle: 'Manage your Account'.tr,

              ontaps: () {

                Get.toNamed(

                  Routes.ACCOUNT,

                );

              },

            ),


            _buildSettingCard(

              icon: Icons.question_mark_outlined,

              title: 'Help'.tr,

              subtitle: 'Read the FAQs'.tr,

              ontaps: () {

                // Get.toNamed(


                //   Routes.HELP,


                // );

              },

            ),


            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.info,

              title: 'About us'.tr,

              subtitle: 'Learn more about us'.tr,

              ontaps: () {

                // Get.toNamed(Routes.ABOUT_US, arguments: {


                //   "ConfigModel": controller.configurationClassModel


                // });

              },

            ),


            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.message,

              title: 'Contact us'.tr,

              subtitle: 'Get in touch with us'.tr,

              ontaps: () {

                // Get.toNamed(Routes.CONTACT_US);

              },

            ),


            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.document_scanner_sharp,

              title: 'Terms and Conditions'.tr,

              subtitle: 'Read the terms and conditions'.tr,

              ontaps: () {

                // Get.toNamed(Routes.TERMS_AND_CONDITIONS, arguments: {


                //   "ConfigModel": controller.configurationClassModel


                // });

              },

            ),


            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.shield,

              title: 'Privacy Policy'.tr,

              subtitle: 'View our privacy policy'.tr,

              ontaps: () {

                // Get.toNamed(Routes.PRIVACY_POLICY, arguments: {


                //   "ConfigModel": controller.configurationClassModel


                // });

              },

            ),


            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.thumb_up,

              title: 'Rate us'.tr,

              subtitle: 'Leave a rating and review'.tr,

              ontaps: () {},

            ),


            SizedBox(

              height: 1.h,

            ),


            _buildSettingCard(

              icon: Icons.logout,

              title: 'Logout'.tr,

              subtitle: 'Sign out of your account'.tr,

              ontaps: () {

                Get.dialog(LogoutView());

              },

            ),


            // Add more notification cards here


            // Add more cards here

          ],

        ),

      ),

    );

  }


  Widget _buildSettingCard({

    required IconData icon,

    required String title,

    required String subtitle,

    required VoidCallback ontaps,

  }) {

    return Card(

      color: CustomColors.white,


      elevation: 0,


      // shape: RoundedRectangleBorder(


      //   borderRadius: BorderRadius.circular(10),


      // ),


      child: ListTile(

        leading: Icon(

          icon,

          color: CustomColors.primery,

        ),

        title: Text(title,

            style: GoogleFonts.poppins(

              fontWeight: FontWeight.w400,

            )),

        subtitle: Text(

          subtitle,

          style: const TextStyle(color: Colors.grey),

        ),

        trailing: const Icon(Icons.arrow_forward_ios),

        onTap: ontaps,

      ),

    );

  }

}

