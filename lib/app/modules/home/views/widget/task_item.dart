import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CustomColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: CustomColors.grey.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            spreadRadius: 2,
            blurRadius: 6,
            color: CustomColors.grey.withOpacity(0.2),
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: CustomSizes.hSize4,
              vertical: CustomSizes.vSize2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bribery',
                      style: GoogleFonts.robotoSerif(
                        fontSize: CustomSizes.fSize12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: CustomSizes.hSize10,
                      width: CustomSizes.hSize12,
                      child: Image.asset(
                        Assets.images.logo.path,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Receiving an unfair advantage',
                  style: GoogleFonts.robotoSerif(
                    fontSize: CustomSizes.fSize10,
                    color: CustomColors.grey.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Biniyam musema',
                  style: GoogleFonts.robotoSerif(
                    fontSize: CustomSizes.fSize10,
                    color: CustomColors.grey.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1,
            thickness: 1.1,
            color: CustomColors.appLightBlue,
          ),
          Padding(
            padding: EdgeInsets.only(
              left: CustomSizes.hSize6,
              right: CustomSizes.hSize4,
              top: CustomSizes.vSize2 * 0.7,
              bottom: CustomSizes.vSize2 * 0.7,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: CustomColors.yellow,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Pending",
                      style: GoogleFonts.poppins(
                        color: CustomColors.white,
                        fontSize: CustomSizes.font_10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.arrow_circle_right_sharp,
                      size: CustomSizes.hSize6 * 0.8,
                      color: CustomColors.black,
                    ),
                    SizedBox(width: CustomSizes.hSize4 * 0.8),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
