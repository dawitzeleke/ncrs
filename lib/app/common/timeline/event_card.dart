import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final bool isPast;
  final bool? isrejected;
  final child;

  EventCard({
    super.key,
    required this.isPast,
    this.isrejected,
    required this.child,
  });

  Widget build(BuildContext context) {
    Color primaryColor =
        isrejected == true ? CustomColors.darkRed : CustomColors.primery;
    return Container(
      margin: const EdgeInsets.all(25),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
          color: isPast ? primaryColor : CustomColors.lightGrey,
          borderRadius: BorderRadius.circular(8)),
      child: child,
    );
  }
}
