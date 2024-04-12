// ignore_for_file: library_private_types_in_public_api

import 'package:ecis/app/common/button/custom_normal_button.dart';
import 'package:ecis/app/common/form/text_input_with_builder.dart';
import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/config/utils/validator_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../controllers/create_report_controller.dart';

class CreateReportView extends GetView<CreateReportController> {
  const CreateReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: buildAppBar(),
        body: FormBuilder(
          key: controller.complainFromKey,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                    child: Padding(
                  padding: EdgeInsets.fromLTRB(7.w, 3.w, 7.w, 0),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 2.h,
                      ),
                      SizedBox(
                        width: 85.w,
                        child: Text(
                          'State your report',
                          style: GoogleFonts.poppins(
                            color: CustomColors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: CustomSizes.font_12,
                          ),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      SizedBox(
                        width: 85.w,
                        child: Text(
                          'your report will remain anonymous throw out the process',
                          style: GoogleFonts.poppins(
                            color: CustomColors.grey,
                            fontSize: CustomSizes.font_10,
                          ),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      SizedBox(
                        width: 85.w,
                        child: Text(
                          'Personal profile',
                          style: GoogleFonts.poppins(
                            color: CustomColors.primery,
                            fontWeight: FontWeight.bold,
                            fontSize: CustomSizes.font_12,
                          ),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            TextFormBuilder(
                              isMandatory: true,
                              validator: ValidationBuilder()
                                  .required('First Name is required')
                                  .build(),
                              labelText: "First name",
                              controller: controller.firstName,
                              inputFormatters: [
                                NoNumberInputFormatter(),
                              ],
                              hint: 'First name',
                              showClearButton: false,
                              autoFocus: false,
                              onChanged: (value) {},
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            TextFormBuilder(
                              isMandatory: true,
                              validator: ValidationBuilder()
                                  .required('Middle Name is required')
                                  .build(),
                              labelText: "Middle name",
                              controller: controller.middleName,
                              inputFormatters: [
                                NoNumberInputFormatter(),
                              ],
                              hint: 'Middle name',
                              showClearButton: false,
                              autoFocus: false,
                              onChanged: (value) {},
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            TextFormBuilder(
                              isMandatory: true,
                              validator: ValidationBuilder()
                                  .required('Last Name is required')
                                  .build(),
                              labelText: "last name",
                              controller: controller.lastName,
                              inputFormatters: [
                                NoNumberInputFormatter(),
                              ],
                              hint: 'last name',
                              showClearButton: false,
                              autoFocus: false,
                              onChanged: (value) {},
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            SizedBox(
                              width: 85.w,
                              child: Text(
                                'Personal profile',
                                style: GoogleFonts.poppins(
                                  color: CustomColors.primery,
                                  fontWeight: FontWeight.bold,
                                  fontSize: CustomSizes.font_12,
                                ),
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              'Is Adoption ?',
                              style: GoogleFonts.poppins(
                                color: CustomColors.lightGrey,
                                fontSize: CustomSizes.font_12,
                              ),
                            ),
                            //  adobation(),
                            SizedBox(
                              height: 2.h,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                    ],
                  ),
                )),
              ),
              buildSubmitButton(),
            ],
          ),
        ));
  }

  // adobation() {
  //   return FormBuilderCheckbox(
  //     initialValue: citizenModel != null ? controller.isAdoption.value : null,
  //     decoration: InputDecoration(
  //       border: InputBorder.none,
  //     ),
  //     name: 'Is Adoption',
  //     title: Text(
  //       'Is Adoption',
  //       style: AppTextStyles.captionBold.copyWith(
  //         color: AppColors.black,
  //         fontSize: AppSizes.font_12,
  //       ),
  //     ),
  //     activeColor: AppColors.primary,
  //     onChanged: (value) {
  //       controller.isAdoption.value = value!;
  //     },
  //   );
  // }

  buildSubmitButton() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: CustomNormalButton(
        text: 'Submit Complaint',
        textStyle: GoogleFonts.poppins(
          color: CustomColors.white,
        ),
        textcolor: CustomColors.white,
        buttoncolor: CustomColors.primery,
        borderRadius: CustomSizes.radius_7,
        padding: EdgeInsets.symmetric(
          vertical: CustomSizes.mp_v_2,
          horizontal: CustomSizes.mp_w_6,
        ),
        onPressed: () {
          // if (controller.complaintTypevalue.value != null) {
          //   controller.check();
          // } else {
          //   AppToasts.showError("please select a complaint type \nand Country");
          // }
        },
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
        "Create Report",
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),
      leadingWidth: 15.w,
    );
  }
}
