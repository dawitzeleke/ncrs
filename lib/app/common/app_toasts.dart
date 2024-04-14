// ignore_for_file: deprecated_member_use

import 'package:bot_toast/bot_toast.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppToasts {
  static showSuccess(String text) {
    BotToast.showCustomNotification(
      toastBuilder: (cancelFunc) {
        return ToastSuccessWidget(
          text: text,
        );
      },
      duration: const Duration(seconds: 2),
      animationDuration: const Duration(milliseconds: 150),
      backButtonBehavior: BackButtonBehavior.ignore,
    );
  }

  static showError(String text) {
    BotToast.showCustomNotification(
      toastBuilder: (cancelFunc) {
        return ToastErrorWidget(
          text: text,
        );
      },
      duration: const Duration(seconds: 2),
      animationDuration: const Duration(milliseconds: 150),
      backButtonBehavior: BackButtonBehavior.ignore,
    );
  }
}

class ToastSuccessWidget extends StatelessWidget {
  const ToastSuccessWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        BotToast.cleanAll();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: CustomColors.secondary,
          borderRadius: BorderRadius.circular(CustomSizes.radius_20 * 2),
        ),
        margin: EdgeInsets.symmetric(
          horizontal: CustomSizes.mp_w_4,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.mp_w_4 * 0.7,
          vertical: CustomSizes.mp_v_1,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle_outline_rounded,
              color: CustomColors.green,
            ),
            SizedBox(
              width: CustomSizes.mp_w_2,
            ),
            Expanded(
                child: Text(
              text,
              style: GoogleFonts.poppins(
                color: CustomColors.black,
              ),
            ))
          ],
        ),
      ),
    );
  }
}

class ToastErrorWidget extends StatelessWidget {
  const ToastErrorWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        BotToast.cleanAll();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: CustomColors.secondary,
          borderRadius: BorderRadius.circular(CustomSizes.radius_20 * 2),
        ),
        margin: EdgeInsets.symmetric(
          horizontal: CustomSizes.mp_w_4,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.mp_w_4 * 0.7,
          vertical: CustomSizes.mp_v_1,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.dangerous,
              color: CustomColors.red,
            ),
            SizedBox(
              width: CustomSizes.mp_w_2,
            ),
            Expanded(
                child: Text(
              text,
              style: GoogleFonts.poppins(
                color: CustomColors.black,
              ),
            ))
          ],
        ),
      ),
    );
  }
}
