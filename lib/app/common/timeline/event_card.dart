// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final bool isPast;
  final bool? isrejected;
  final child;

  const EventCard({
    super.key,
    required this.isPast,
    this.isrejected,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    Color primaryColor = isrejected == true
        ? CustomColors.darkRed
        : CustomColors.primery.withOpacity(0.8);
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: isPast ? primaryColor : CustomColors.lightGrey,
          borderRadius: BorderRadius.circular(8)),
      child: child,
    );
  }
}
