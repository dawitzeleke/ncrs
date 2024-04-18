import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecis/config/themes/app_theme.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

class FeaturedNewsItem extends StatelessWidget {
  const FeaturedNewsItem({
    super.key,
    required this.imageUrl,
    required this.newsDescription,
    required this.date,
    required this.locationCity,
  });

  final String imageUrl;
  final String newsDescription;
  final String date;
  final String locationCity;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //  Get.toNamed(Routes.NEWS_DETAILS);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: CustomSizes.mp_w_1),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                height: 30.h,
                width: double.infinity,
                placeholder: (context, str) => Container(
                  color: CustomColors.white,
                  height: 30.h,
                ),
                errorWidget: (context, url, error) => Container(
                  color: CustomColors.white,
                  height: 30.h,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: CustomColors.primery.withOpacity(0.4),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(10.0),
                    bottomRight: Radius.circular(10.0),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: CustomSizes.mp_v_2 * 0.8,
                  horizontal: CustomSizes.mp_w_4,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: Text(
                      newsDescription,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                          fontSize: CustomSizes.font_10,
                          color: CustomColors.white),
                    )),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          date,
                          style: TextStyle(
                            color: CustomColors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: CustomSizes.font_12,
                          ),
                        ),
                        SizedBox(height: CustomSizes.mp_v_1 * 0.8),
                        Container(
                          decoration: BoxDecoration(
                            color: CustomColors.primery,
                            borderRadius: BorderRadius.circular(100.0),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: CustomSizes.mp_v_1 * 0.4,
                            horizontal: CustomSizes.mp_w_2,
                          ),
                          child: Center(
                            child: Text(
                              locationCity,
                              style: TextStyle(
                                color: CustomColors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: CustomSizes.font_10,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
