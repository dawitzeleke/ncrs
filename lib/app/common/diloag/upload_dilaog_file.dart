// ignore_for_file: must_be_immutable

import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class UploadDialogFile extends StatelessWidget {
  final VoidCallback onUpload;
  final String title;
  final List<String> contentTexts;

  const UploadDialogFile({
    super.key,
    required this.onUpload,
    required this.title,
    required this.contentTexts,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: Center(
        child: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          // Add the image at the top of the list

          // Map over the contentTexts to create the list tiles
          ...contentTexts.map((text) {
            return ListTile(
              dense: true,
              visualDensity: VisualDensity.comfortable,
              title: Row(
                children: [
                  const Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.circle,
                          color: CustomColors.primery,
                          size: 9,
                        ),
                        // Add some spacing between the icon and text
                      ],
                    ),
                  ),
                  Expanded(
                    flex:
                        9, // Give more flex to the text to allow it to occupy more space
                    child: Text(text,
                        style: GoogleFonts.poppins(
                          color: CustomColors.black,
                          fontSize: 15,
                        )),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
      actions: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceEvenly, // Center the buttons horizontally
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColors.darkRed),
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: Text(
                'Cancel'.tr,
                style: GoogleFonts.poppins(color: CustomColors.white),
              ),
            ),
            const SizedBox(width: 8), // Add spacing between the buttons
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColors.primery),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                onUpload(); // Call the provided callback function
              },
              child: Text(
                'Upload'.tr,
                style: GoogleFonts.poppins(color: CustomColors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
