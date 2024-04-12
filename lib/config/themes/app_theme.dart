// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

class AppTheme {
  const AppTheme();

  static ThemeData light = ThemeData(
    visualDensity: VisualDensity.adaptivePlatformDensity,
    fontFamily: 'Poppins',
    textSelectionTheme: const TextSelectionThemeData(
      selectionHandleColor: CustomColors.appLightBlue,
      cursorColor: CustomColors.black,
      selectionColor: CustomColors.white,
    ),
  );

  static const annotatedRegionValue = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  );
}

class CustomSizes {
  ///for padding and margin sizes
  ///horizontal sizes
  static final double mp_w_1 = 1.w;
  static final double mp_w_2 = 2.w;
  static final double mp_w_3 = 3.w;
  static final double mp_w_4 = 4.w;
  static final double mp_w_6 = 6.w;
  static final double mp_w_8 = 8.w;
  static final double mp_w_10 = 10.w;
  static final double mp_w_12 = 12.w;
  static final double mp_w_14 = 14.w;
  static final double mp_w_16 = 16.w;

  ///for padding and margin sizes
  ///vertical sizes
  static final double mp_v_1 = 1.h;
  static final double mp_v_2 = 2.h;
  static final double mp_v_3 = 3.h;
  static final double mp_v_4 = 4.h;
  static final double mp_v_6 = 6.h;
  static final double mp_v_8 = 8.h;
  static final double mp_v_9 = 9.h;
  static final double mp_v_10 = 10.h;
  static final double mp_v_12 = 12.h;
  static final double mp_v_14 = 14.h;
  static final double mp_v_16 = 16.h;
  static final double mp_v_30 = 30.h;

  ///for font sizes
  static final double font_2 = 2.sp;
  static final double font_4 = 4.sp;
  static final double font_6 = 6.sp;
  static final double font_8 = 8.sp;
  static final double font_9 = 9.sp;
  static final double font_10 = 10.sp;
  static final double font_11 = 11.sp;
  static final double font_12 = 12.sp;
  static final double font_14 = 14.sp;
  static final double font_16 = 16.sp;
  static final double font_18 = 18.sp;
  static final double font_20 = 20.sp;
  static final double font_22 = 22.sp;
  static final double font_24 = 24.sp;
  static final double font_26 = 26.sp;
  static final double font_28 = 28.sp;

  ///for icon sizes
  static final double icon_size_2 = 2.w;
  static final double icon_size_3 = 3.w;
  static final double icon_size_4 = 4.w;
  static final double icon_size_6 = 6.w;
  static final double icon_size_7 = 7.w;
  static final double icon_size_8 = 8.w;
  static final double icon_size_10 = 10.w;
  static final double icon_size_12 = 12.w;
  static final double icon_size_14 = 14.w;
  static final double icon_size_16 = 16.w;
  static final double icon_size_18 = 18.w;
  static final double icon_size_20 = 20.w;
  static final double icon_size_22 = 22.w;
  static final double icon_size_24 = 24.w;
  static final double icon_size_26 = 26.w;
  static final double icon_size_28 = 28.w;
  static final double icon_size_30 = 30.w;
  static final double icon_size_32 = 32.w;

  ///for shape radius
  static const double radius_2 = 2;
  static const double radius_3 = 3;
  static const double radius_4 = 4;
  static const double radius_5 = 5;
  static const double radius_6 = 6;
  static const double radius_7 = 7;
  static final double radius_20 = 20;
  //from anwar

  /// VERTICAL
  static final vSize1 = 1.h;
  static final vSize2 = 2.h;
  static final vSize4 = 4.h;
  static final vSize6 = 6.h;
  static final vSize8 = 8.h;
  static final vSize10 = 10.h;
  static final vSize12 = 12.h;
  static final vSize14 = 14.h;
  static final vSize16 = 16.h;
  static final vSize18 = 18.h;
  static final vSize20 = 20.h;
  static final vSize22 = 22.h;
  static final vSize24 = 24.h;
  static final vSize26 = 26.h;
  static final vSize28 = 28.h;
  static final vSize30 = 30.h;
  static final vSize32 = 32.h;
  static final vSize34 = 34.h;
  static final vSize36 = 36.h;
  static final vSize38 = 38.h;
  static final vSize40 = 40.h;
  static final vSize42 = 42.h;
  static final vSize44 = 44.h;
  static final vSize46 = 46.h;
  static final vSize48 = 48.h;
  static final vSize50 = 50.h;

  /// HORIZONTAL
  static final hSize1 = 1.w;
  static final hSize2 = 2.w;
  static final hSize4 = 4.w;
  static final hSize6 = 6.w;
  static final hSize8 = 8.w;
  static final hSize10 = 10.w;
  static final hSize12 = 12.w;
  static final hSize14 = 14.w;
  static final hSize16 = 16.w;
  static final hSize18 = 18.w;
  static final hSize20 = 20.w;
  static final hSize22 = 22.w;
  static final hSize24 = 24.w;
  static final hSize26 = 26.w;
  static final hSize28 = 28.w;
  static final hSize30 = 30.w;
  static final hSize32 = 32.w;
  static final hSize34 = 34.w;
  static final hSize36 = 36.w;
  static final hSize38 = 38.w;
  static final hSize40 = 40.w;
  static final hSize42 = 42.w;
  static final hSize44 = 44.w;
  static final hSize46 = 46.w;
  static final hSize48 = 48.w;
  static final hSize50 = 50.w;

  /// FONT SIZES
  static final fSize2 = 2.sp;
  static final fSize4 = 4.sp;
  static final fSize6 = 6.sp;
  static final fSize8 = 8.sp;
  static final fSize10 = 10.sp;
  static final fSize12 = 12.sp;
  static final fSize14 = 14.sp;
  static final fSize16 = 16.sp;
  static final fSize18 = 18.sp;
  static final fSize20 = 20.sp;
  static final fSize22 = 22.sp;
  static final fSize24 = 24.sp;
  static final fSize26 = 26.sp;
  static final fSize28 = 28.sp;
  static final fSize30 = 30.sp;
  static final fSize32 = 32.sp;
  static final fSize34 = 34.sp;
}

class CustomColors {
  static const primery = Color(0xff01587F);
  static const secondary = Color.fromARGB(255, 233, 230, 225);

  ///primary colors
  static const blue = Color(0xff0859A8);

  static const darkBlue = Color(0xff18385A);
  static const appLightBlue = Color(0xffb1c9e3);
  static const lightBlue = Color.fromARGB(255, 53, 117, 185);
  static const gold = Color(0xffE4A400);

  ///light colors
  static const white = Color(0xffffffff);
  static const lightWhite = Color(0xffeff0f2);
  static const lightGrey = Color(0xffC2C3C8);
  static const lightIconColor = Color(0xffB1C9E3);

  ///dark colors
  static const black = Color(0xff272727);
  static const lightBlack = Color(0xff343434);
  static const grey = Color(0xff767676);
  static const darkRed = Color(0xff8b0000);

  ///other colors
  static const green = Color(0xff009c77);
  static const yellow = Color(0xffffc317);
  static const red = Color(0xffef2118);
  static const violet = Color(0xff3013AA);

  static Color toastMessageBackground =
      const Color(0xff32363a).withOpacity(0.8);
}

class AppTypography {
  static final TextStyle poppins10W400 = TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle poppins12W600 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle poppins12W400 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle poppins14W400 = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle poppins14W800 = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w800,
  );

  static final TextStyle poppins14W600 = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle poppins14W500 = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle poppins16W500 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle poppins16W700 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle poppins16W900 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w900,
  );

  static final TextStyle poppins18W400 = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle poppins20W600 = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle poppins22W800 = TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeight.w800,
  );

  static final TextStyle poppins24W500 = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle poppins26W500 = TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle poppins26W700 = TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle poppins26W900 = TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w900,
  );

  static final TextStyle poppins28W400 = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle poppins30W600 = TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle poppins30W800 = TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w800,
  );
}
