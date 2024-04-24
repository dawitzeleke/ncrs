// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:ecis/app/common/timeline/event_card.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:timeline_tile/timeline_tile.dart';

class MyTimeLineTiles extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final bool isPast;
  final bool? isrejected;
  final eventchild;
  const MyTimeLineTiles({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.isPast,
    this.isrejected,
    required this.eventchild,
  });

  @override
  Widget build(BuildContext context) {
    Color primaryColor =
        isrejected == true ? CustomColors.darkRed : CustomColors.primery;
    return TimelineTile(
      isFirst: isFirst,
      isLast: isLast,
      beforeLineStyle: LineStyle(
        color: isPast ? primaryColor : CustomColors.lightGrey,
      ),
      indicatorStyle: IndicatorStyle(
        width: 30,
        color: isPast ? primaryColor : CustomColors.lightGrey,
        iconStyle: IconStyle(
          iconData: Icons.done,
          color: isPast ? Colors.white : CustomColors.lightGrey,
        ),
      ),
      endChild: EventCard(
        isPast: isPast,
        isrejected: isrejected,
        child: eventchild,
      ),
    );
  }
}
