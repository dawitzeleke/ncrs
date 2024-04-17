import 'package:dotted_line/dotted_line.dart';


import 'package:ecis/app/common/button/custom_normal_button.dart';


import 'package:ecis/config/themes/app_theme.dart';


import 'package:ecis/config/utils/constants.dart';


import 'package:ecis/config/utils/lang_util.dart';


import 'package:flutter/material.dart';


import 'package:get/get.dart';


import 'package:google_fonts/google_fonts.dart';


import 'package:sizer/sizer.dart';


import '../controllers/language_controller.dart';


class LanguageView extends GetView<LanguageController> {

  const LanguageView({super.key});


  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: buildAppBar(),

      body: Container(

        width: 95.w,

        padding: EdgeInsets.symmetric(

          vertical: CustomSizes.mp_v_1,

          horizontal: CustomSizes.mp_w_2 / 2,

        ),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(

            CustomSizes.radius_4,

          ),

        ),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.center,

          mainAxisAlignment: MainAxisAlignment.start,

          children: [

            SizedBox(

              height: CustomSizes.mp_v_1,

            ),


            ///HEADER TEXTS


            buildDialogHeader(context),


            SizedBox(

              height: CustomSizes.mp_v_2,

            ),


            const DottedLine(

              dashColor: Colors.grey,

            ),


            SizedBox(

              height: CustomSizes.mp_v_6,

            ),


            ///BUILD LANGUAGE LIST


            buildLanguageList(context),


            SizedBox(

              height: CustomSizes.mp_v_6,

            ),


            ///ADD BUTTON


            buildAddButton(context),


            SizedBox(

              height: CustomSizes.mp_v_2,

            ),

          ],

        ),

      ),

    );

  }


  AppBar buildAppBar() {

    return AppBar(

      backgroundColor: CustomColors.white,


      elevation: 0,


      //automaticallyImplyLeading: false,


      leading: IconButton(

        icon: Icon(

          Icons.arrow_back,

          size: CustomSizes.icon_size_6,

          color: CustomColors.primery,

        ),

        onPressed: (() {

          Get.back();

        }),

      ),


      centerTitle: true,


      title: Text(

        "Languages".tr,

        style: GoogleFonts.poppins(

          color: CustomColors.grey,

          fontSize: CustomSizes.font_14,

        ),

      ),


      leadingWidth: 15.w,

    );

  }


  buildDialogHeader(context) {

    return Padding(

      padding: EdgeInsets.only(

        left: CustomSizes.mp_w_4,

        right: CustomSizes.mp_w_2,

      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            crossAxisAlignment: CrossAxisAlignment.center,

            children: [

              Text(

                "Languages".tr,

                style: GoogleFonts.poppins(),

              ),

              IconButton(

                onPressed: () {

                  ///CLOSE DIALOG


                  Navigator.pop(context); // Close the dialog

                },

                icon: Icon(

                  Icons.language,

                  size: CustomSizes.icon_size_6,

                  color: Colors.grey,

                ),

              )

            ],

          ),

          Padding(

            padding: EdgeInsets.only(

              right: CustomSizes.mp_w_4,

            ),

            child: Text(

              "Select your preferred language".tr,

              style: GoogleFonts.poppins(),

            ),

          ),

        ],

      ),

    );

  }


  buildAddButton(context) {

    return Padding(

      padding: EdgeInsets.symmetric(

        horizontal: CustomSizes.mp_w_4,

      ),

      child: Align(

        alignment: Alignment.center,

        child: IntrinsicWidth(

          child: CustomNormalButton(

            text: 'Set Language'.tr,

            onPressed: () {

              ///CLOSE DIALOG


              Get.back();

            },

            padding: const EdgeInsets.all(8.0),

            buttoncolor: CustomColors.primery,

            textcolor: CustomColors.white,

          ),

        ),

      ),

    );

  }


  Widget buildLanguageList(BuildContext context) {

    String selectedLanguage = LanUtil.getSelecctedLanguage();


    List<String> languages = [

      Constants.lanEn,

      Constants.lanAm,

      Constants.lanor,

      Constants.lanti,

      Constants.lanso,

    ];


    List<bool> isSelectedFlags =

        languages.map((lang) => lang == selectedLanguage).toList();


    return SingleChildScrollView(

      child: Padding(

        padding: EdgeInsets.all(CustomSizes.mp_w_8),

        child: Column(

          children: [

            // First row


            Row(

              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [

                LanguageButton(

                  languageName: 'English',

                  isSelected: isSelectedFlags[0],

                  onPressed: () {

                    isSelectedFlags = List.filled(languages.length, false);


                    isSelectedFlags[0] = true;


                    LanUtil.saveLanguage(Constants.lanEn);


                    controller.changeLang(Constants.lanEn);

                  },

                ),

                LanguageButton(

                  languageName: 'አማርኛ',

                  isSelected: isSelectedFlags[1],

                  onPressed: () {

                    isSelectedFlags = List.filled(languages.length, false);


                    isSelectedFlags[1] = true;


                    LanUtil.saveLanguage(Constants.lanAm);


                    controller.changeLang(Constants.lanAm);

                  },

                ),

              ],

            ),


            SizedBox(height: 2.h),


            Row(

              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [

                LanguageButton(

                  languageName: 'Affan Oromoo',

                  isSelected: isSelectedFlags[2],

                  onPressed: () {

                    isSelectedFlags = List.filled(languages.length, false);


                    isSelectedFlags[2] = true;


                    LanUtil.saveLanguage(Constants.lanor);

                    controller.changeLang(Constants.lanor);

                  },

                ),

                LanguageButton(

                  languageName: 'ትግርኛ',

                  isSelected: isSelectedFlags[3],

                  onPressed: () {

                    // isSelectedFlags = List.filled(languages.length, false);


                    // isSelectedFlags[3] = true;


                    // LanUtil.saveLanguage(Constants.lanti);


                    // languagehController.changeLang(Constants.lanti);

                  },

                ),

              ],

            ),


            SizedBox(height: 2.h),


            Padding(

              padding: const EdgeInsets.only(left: 10.0),

              child: Row(

                mainAxisAlignment: MainAxisAlignment.start,

                children: [

                  LanguageButton(

                    languageName: 'Soomaali',

                    isSelected: isSelectedFlags[4],

                    onPressed: () {

                      // setState(() {


                      //   isSelectedFlags = List.filled(languages.length, false);


                      //   isSelectedFlags[4] = true;


                      //   LanUtil.saveLanguage(Constants.lanso);


                      //   languagehController.changeLang(Constants.lanso);


                      // });

                    },

                  ),

                ],

              ),

            ),


            // Second row


            SizedBox(height: 2.h),


            // Row(


            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,


            //   children: [


            //     LanguageButton(


            //       languageName: 'Affan Oromoo',


            //       isSelected: isSelectedFlags[2],


            //       onPressed: () {


            //         setState(() {


            //           isSelectedFlags = List.filled(languages.length, false);


            //           isSelectedFlags[2] = true;


            //           LanUtil.saveLanguage(Constants.lanor);


            //           controller.changeLang(Constants.lanor);


            //         });


            //       },


            //     ),


            //     LanguageButton(


            //       languageName: 'ትግርኛ',


            //       isSelected: isSelectedFlags[3],


            //       onPressed: () {


            //         setState(() {


            //           isSelectedFlags = List.filled(languages.length, false);


            //           isSelectedFlags[3] = true;


            //           LanUtil.saveLanguage(Constants.lanti);


            //           controller.changeLang(Constants.lanti);


            //         });


            //       },


            //     ),


            //   ],


            // ),


            // Third row


            SizedBox(height: 2.h),


            // Padding(


            //   padding: const EdgeInsets.only(left: 10.0),


            //   child: Row(


            //     mainAxisAlignment: MainAxisAlignment.start,


            //     children: [


            //       LanguageButton(


            //         languageName: 'Soomaali',


            //         isSelected: isSelectedFlags[4],


            //         onPressed: () {


            //           setState(() {


            //             isSelectedFlags = List.filled(languages.length, false);


            //             isSelectedFlags[4] = true;


            //             LanUtil.saveLanguage(Constants.lanso);


            //             controller.changeLang(Constants.lanso);


            //           });


            //         },


            //       ),


            //     ],


            //   ),


            // ),

          ],

        ),

      ),

    );

  }

}


class LanguageButton extends StatelessWidget {

  final String languageName;


  final bool isSelected;


  final VoidCallback onPressed;


  const LanguageButton({

    super.key,

    required this.languageName,

    required this.isSelected,

    required this.onPressed,

  });


  @override

  Widget build(BuildContext context) {

    return SizedBox(

      height: 8.h,

      width: 35.w,

      child: ElevatedButton(

        onPressed: onPressed,

        style: ElevatedButton.styleFrom(

          foregroundColor: Colors.white,

          backgroundColor: isSelected ? CustomColors.primery : Colors.grey,

          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(CustomSizes.radius_4),

          ),

        ),

        child: Padding(

          padding: const EdgeInsets.all(8),

          child: Text(

            languageName,

            style: GoogleFonts.poppins(

              fontSize: CustomSizes.font_10,

              color: isSelected ? Colors.white : Colors.black,

            ),

          ),

        ),

      ),

    );

  }

}

