// ignore_for_file: must_be_immutable, non_constant_identifier_names

import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class ReportDialogFile extends StatelessWidget {
  final String title;
  final String responsible_person;
  final String id;
  final String institution_name;
  final String description;

  const ReportDialogFile({
    super.key,
    required this.title,
    required this.id,
    required this.responsible_person,
    required this.institution_name,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: Center(
        child: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            height: 2.h,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Case number".tr,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 1.h,
              ),
              Text(
                id,
                style: GoogleFonts.poppins(fontWeight: FontWeight.normal),
              ),
            ],
          ),
          const Divider(
            height: 1,
            thickness: 1.1,
            color: CustomColors.appLightBlue,
          ),
          SizedBox(
            height: 2.h,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Responsible person".tr,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 1.h,
              ),
              Text(
                responsible_person,
                style: GoogleFonts.poppins(fontWeight: FontWeight.normal),
              ),
            ],
          ),
          const Divider(
            height: 1,
            thickness: 1.1,
            color: CustomColors.appLightBlue,
          ),
          SizedBox(
            height: 2.h,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Institution name".tr,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 1.h,
              ),
              Text(
                institution_name,
                style: GoogleFonts.poppins(fontWeight: FontWeight.normal),
              ),
            ],
          ),
          const Divider(
            height: 1,
            thickness: 1.1,
            color: CustomColors.appLightBlue,
          ),
          SizedBox(
            height: 2.h,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Description".tr,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 1.h,
              ),
              Text(
                description,
                style: GoogleFonts.poppins(fontWeight: FontWeight.normal),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.center, // Center the buttons horizontally
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColors.primery),
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: Text(
                'Ok'.tr,
                style: GoogleFonts.poppins(color: CustomColors.white),
              ),
            ),
            const SizedBox(width: 8), // Add spacing between the buttons
          ],
        ),
      ],
    );
  }
}
