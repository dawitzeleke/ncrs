import 'package:ecis/app/modules/remove_account/model/removal_reasons.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class AppDropdown extends StatelessWidget {
  const AppDropdown({
    Key? key,
    required this.value,
    required this.items,
    this.hint,
    this.onChanged,
  }) : super(key: key);

  /// MANDATORY
  final String value;
  final List<DropdownMenuItem<String>> items;

  /// OPTIONAL
  final String? hint;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      //value: value,
      items: items,

      style: GoogleFonts.poppins(
          color: CustomColors.primery,
          fontWeight: FontWeight.normal,
          fontSize: CustomSizes.font_12),
      onChanged: onChanged,

      decoration: InputDecoration(
        hintText: hint!.tr,
        hintStyle: GoogleFonts.poppins(
          color: CustomColors.black,
          fontSize: CustomSizes.font_12,
        ),
        labelStyle: GoogleFonts.poppins(
          color: CustomColors.black,
          fontSize: CustomSizes.font_12,
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.grey, // Set border line color to gray
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.grey, // Set border line color to gray
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.grey, // Set border line color to gray
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
