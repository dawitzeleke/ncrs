// ignore_for_file: deprecated_member_use

import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ItemFaq extends StatefulWidget {
  const ItemFaq({super.key, required this.title, required this.subtitle});

  final String title;
  final List<String> subtitle;

  @override
  State<ItemFaq> createState() => _ItemFaqState();
}

class _ItemFaqState extends State<ItemFaq> {
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///BUILD TOP VIEW
        buildTopView(),

        const Divider(
          color: CustomColors.lightGrey,
          thickness: 1.0,
          height: 1.0,
        ),

        ///BUILD EXPANDED VIEW
        buildExpandedView(),
      ],
    );
  }

  buildTopView() {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.mp_w_6,
          vertical: CustomSizes.mp_v_1,
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                isExpanded
                    ? Assets.icons.questionmark
                    : Assets.icons.questionmark,
                width: CustomSizes.icon_size_6,
                color: isExpanded ? CustomColors.primery : CustomColors.grey,
              ),
            ),
            SizedBox(
              width: CustomSizes.mp_w_4,
            ),
            Expanded(
              child: Text(
                widget.title,
                style: isExpanded
                    ? GoogleFonts.poppins(
                        color: CustomColors.lightBlack,
                      )
                    : GoogleFonts.poppins(
                        color: CustomColors.lightBlack,
                      ),
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              icon: SvgPicture.asset(
                isExpanded
                    ? Assets.icons.chevronDown
                    : Assets.icons.chevronRight,
                width: CustomSizes.icon_size_6,
                color: CustomColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildExpandedView() {
    return isExpanded
        ? Container(
            color: CustomColors.secondary,
            padding: EdgeInsets.symmetric(
              horizontal: CustomSizes.mp_w_6,
            ),
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(
                vertical: CustomSizes.mp_v_4 * 0.7,
              ),
              itemBuilder: (context, index) {
                return buildAnswer();
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: CustomSizes.mp_v_4 * 0.8,
                );
              },
              itemCount: 1,
            ),
            // child: Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: widget.description
            //       .map(
            //         (e) => Padding(
            //           padding: EdgeInsets.only(bottom: CustomSizes.mp_v_2),
            //           child: Text(
            //             e,
            //             style: AppTextStyles.bodyLargeBold.copyWith(color: CustomColors.primaryDark),
            //           ),
            //         ),
            //       )
            //       .toList(),
            // ),
          )
        : const SizedBox();
  }

  buildAnswer() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.separated(
          separatorBuilder: (context, index) {
            return SizedBox(
              height: CustomSizes.mp_v_4 * 0.8,
            );
          },
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.subtitle.length,
          itemBuilder: (context, index) => _buildListItem(index),
        ),
      ],
    );
  }

  _buildListItem(int index) {
    return Text(
      widget.subtitle[index],
      style: GoogleFonts.poppins(
        color: CustomColors.black,
      ),
    );
  }
}
