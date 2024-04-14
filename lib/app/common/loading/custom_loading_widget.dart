// ignore_for_file: depend_on_referenced_packages

import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

class CustomLoadingWidget extends StatelessWidget {
  const CustomLoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CustomColors.lightWhite.withOpacity(0.9),
      child: Center(
        child: SizedBox(
          width: CustomSizes.mp_w_12,
          height: CustomSizes.mp_w_12,
          child: CircularProgressIndicator(
            color: CustomColors.primery,
            strokeWidth: 4,
          ),
        ),
      ),
    );
  }
}
