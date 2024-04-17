// ignore_for_file: deprecated_member_use

import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_svg/flutter_svg.dart';


class EmpityWidget extends StatelessWidget {
  final String title;

  const EmpityWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            Assets.icons.empty,
            color: CustomColors.primery,
            width: CustomSizes.icon_size_12,
          ),
          Text(
            title,
            style: GoogleFonts.poppins(
                color: CustomColors.grey, fontSize: CustomSizes.font_12),
          ),
        ],
      ),
    );
  }
}
