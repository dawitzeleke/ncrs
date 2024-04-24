// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'dart:io';

import 'package:ecis/app/common/app_toasts.dart';
import 'package:ecis/app/common/button/custom_normal_button.dart';
import 'package:ecis/app/common/diloag/upload_dilaog_file.dart';
import 'package:ecis/app/common/form/phone_number_input.dart';

import 'package:ecis/app/common/form/text_input_with_builder.dart';
import 'package:ecis/app/common/loading/custom_loading_widget.dart';
import 'package:ecis/app/data/enums.dart';
import 'package:ecis/gen/assets.gen.dart';

import 'package:file_picker/file_picker.dart';
import 'package:ecis/config/themes/app_theme.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_svg/svg.dart';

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
          clearValueOnUnregister: false,
          child: Column(
            children: [
              Obx(
                () => controller.networkStatus.value == NetworkStatus.LOADING
                    ? const Center(child: CustomLoadingWidget())
                    : Expanded(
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
                                  'State your report'.tr,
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
                                  'your report will remain anonymous throw out the process'
                                      .tr,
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
                                  'your Personal profile'.tr,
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
                                      isMandatory: false,
                                      maxlength: 30,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.deny(
                                            RegExp('[0-9]')),
                                      ],
                                      labelText: "First name".tr,
                                      controller: controller.firstName,
                                      hint: 'First name'.tr,
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: false,
                                      maxlength: 30,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.deny(
                                            RegExp('[0-9]')),
                                      ],
                                      labelText: "Middle name".tr,
                                      controller: controller.middleName,
                                      hint: 'Middle name'.tr,
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: false,
                                      maxlength: 30,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.deny(
                                            RegExp('[0-9]')),
                                      ],
                                      labelText: "last name".tr,
                                      controller: controller.lastName,
                                      hint: 'last name'.tr,
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 57.w,
                                          child: Text(
                                            'Make sure that what you are Reporting is a crime of corruption'
                                                .tr,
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
                                          "*",
                                          style: TextStyle(
                                              color: CustomColors.darkRed,
                                              fontSize: CustomSizes.font_14),
                                        ),
                                      ],
                                    ),
                                    FormBuilderRadioGroup(
                                      name: 'my_language',
                                      activeColor: CustomColors.primery,
                                      validator: ValidationBuilder()
                                          .required('this field is required'.tr)
                                          .build(),
                                      decoration: InputDecoration(
                                        labelStyle: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        enabledBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),
                                      onChanged: (value) {
                                        if (value == "Yes It is".tr) {
                                          controller.isCorrupation.value = true;
                                        } else {
                                          controller.isCorrupation.value =
                                              false;
                                        }
                                      },
                                      options: [
                                        'Yes It is'.tr,
                                        'I am not sure'.tr,
                                      ]
                                          .map((lang) => FormBuilderFieldOption(
                                                value: lang,
                                                child: Text(
                                                  lang,
                                                  style: GoogleFonts.poppins(
                                                    color: CustomColors.grey,
                                                    fontSize:
                                                        CustomSizes.font_12,
                                                  ),
                                                ),
                                              ))
                                          .toList(growable: false),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 57.w,
                                          child: Text(
                                            'Make sure that the information you indicate is not provided to any other party'
                                                .tr,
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
                                          "*",
                                          style: TextStyle(
                                              color: CustomColors.darkRed,
                                              fontSize: CustomSizes.font_14),
                                        ),
                                      ],
                                    ),
                                    FormBuilderRadioGroup(
                                      name: 'Referred',
                                      activeColor: CustomColors.primery,
                                      validator: ValidationBuilder()
                                          .required('this field is required'.tr)
                                          .build(),
                                      decoration: InputDecoration(
                                        labelStyle: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        enabledBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),
                                      onChanged: (value) {
                                        if (value == "Not Referred".tr) {
                                          controller.isRefered.value = true;
                                        } else {
                                          controller.isRefered.value = false;
                                        }
                                      },
                                      options: [
                                        'Not Referred'.tr,
                                        'Referred to judicial institutions'.tr,
                                      ]
                                          .map((lang) => FormBuilderFieldOption(
                                                value: lang,
                                                child: Text(
                                                  lang,
                                                  style: GoogleFonts.poppins(
                                                    color: CustomColors.grey,
                                                    fontSize:
                                                        CustomSizes.font_12,
                                                  ),
                                                ),
                                              ))
                                          .toList(growable: false),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    SizedBox(
                                      width: 85.w,
                                      child: Text(
                                        'Briefly write the information you Report'
                                            .tr,
                                        style: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: true,
                                      validator: ValidationBuilder()
                                          .required('Detail is required'.tr)
                                          .build(),
                                      labelText: "Detail".tr,
                                      controller: controller.detail,
                                      maxlength: 100,
                                      maxline: 3,
                                      hint: '',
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
                                        'The full name of the person directly concerned with the Report'
                                            .tr,
                                        style: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: true,
                                      maxlength: 30,
                                      validator: ValidationBuilder()
                                          .required('Full Name is required'.tr)
                                          .build(),
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.deny(
                                            RegExp('[0-9]')),
                                      ],
                                      labelText: "Full name".tr,
                                      controller: controller.fullname,
                                      hint: 'Full name'.tr,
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
                                        'The address of the person'.tr,
                                        style: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: true,
                                      validator: ValidationBuilder()
                                          .required(
                                              'Residential address is required'
                                                  .tr)
                                          .build(),
                                      maxlength: 30,
                                      labelText: "Residential address".tr,
                                      controller: controller.address,
                                      hint: '',
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: true,
                                      maxlength: 30,
                                      validator: ValidationBuilder()
                                          .required(
                                              'Workplace/Institution is required'
                                                  .tr)
                                          .build(),
                                      labelText: "Workplace/Institution".tr,
                                      controller: controller.workplace,
                                      hint: '',
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: false,
                                      maxlength: 30,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        PhoneNumberInputFormatter(
                                            maxLength: 30),
                                      ],
                                      labelText: "Phone number".tr,
                                      controller: controller.phone,
                                      hint: '',
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 57.w,
                                          child: Text(
                                            'Names and addresses of other associated parties to whom the suggestion of corruption applies'
                                                .tr,
                                            style: GoogleFonts.poppins(
                                              color: CustomColors.primery,
                                              fontWeight: FontWeight.bold,
                                              fontSize: CustomSizes.font_12,
                                            ),
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    TextFormBuilder(
                                      isMandatory: false,
                                      labelText: "Associated parties".tr,
                                      controller: controller.associated,
                                      maxlength: 100,
                                      maxline: 3,
                                      hint: '',
                                      showClearButton: false,
                                      autoFocus: false,
                                      onChanged: (value) {},
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 57.w,
                                          child: Text(
                                            'Indicate where the commission can find physical and documentary or digital evidence'
                                                .tr,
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
                                          "*",
                                          style: TextStyle(
                                              color: CustomColors.darkRed,
                                              fontSize: CustomSizes.font_14),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    FormBuilderRadioGroup(
                                      name: 'evidence',
                                      onChanged: (value) {
                                        if (value == "I know".tr) {
                                          controller.isevidenceAvailable.value =
                                              true;
                                        } else {
                                          controller.evidence.clear();
                                          controller.isevidenceAvailable.value =
                                              false;
                                        }
                                      },
                                      activeColor: CustomColors.primery,
                                      decoration: InputDecoration(
                                        labelStyle: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        enabledBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),
                                      options: [
                                        'I know'.tr,
                                        'I do not know'.tr,
                                      ]
                                          .map((lang) => FormBuilderFieldOption(
                                                value: lang,
                                                child: Text(
                                                  lang,
                                                  style: GoogleFonts.poppins(
                                                    color: CustomColors.grey,
                                                    fontSize:
                                                        CustomSizes.font_12,
                                                  ),
                                                ),
                                              ))
                                          .toList(growable: false),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Obx(() =>
                                        controller.isevidenceAvailable.isTrue
                                            ? TextFormBuilder(
                                                isMandatory: controller
                                                        .isevidenceAvailable
                                                        .value
                                                    ? true
                                                    : false,
                                                validator: controller
                                                        .isevidenceAvailable
                                                        .value
                                                    ? ValidationBuilder()
                                                        .required(
                                                            'evidence is required'
                                                                .tr)
                                                        .build()
                                                    : null,
                                                labelText: "Evidence".tr,
                                                controller: controller.evidence,
                                                maxlength: 100,
                                                maxline: 3,
                                                hint: '',
                                                showClearButton: false,
                                                autoFocus: false,
                                                onChanged: (value) {},
                                              )
                                            : const SizedBox()),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    SizedBox(
                                      width: 85.w,
                                      child: Text(
                                        'If there are documents that will help the commission'
                                            .tr,
                                        style: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    FormBuilderRadioGroup(
                                      name: 'isdocuments',
                                      onChanged: (value) {
                                        if (value == "Yes".tr) {
                                          controller.isDocumnatAvailable.value =
                                              true;
                                        } else {
                                          controller.isDocumnatAvailable.value =
                                              false;
                                        }
                                      },
                                      activeColor: CustomColors.primery,
                                      decoration: InputDecoration(
                                        labelStyle: GoogleFonts.poppins(
                                          color: CustomColors.primery,
                                          fontWeight: FontWeight.bold,
                                          fontSize: CustomSizes.font_12,
                                        ),
                                        enabledBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),
                                      options: [
                                        'Yes'.tr,
                                        'No'.tr,
                                      ]
                                          .map((lang) => FormBuilderFieldOption(
                                                value: lang,
                                                child: Text(
                                                  lang,
                                                  style: GoogleFonts.poppins(
                                                    color: CustomColors.grey,
                                                    fontSize:
                                                        CustomSizes.font_12,
                                                  ),
                                                ),
                                              ))
                                          .toList(growable: false),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Obx(
                                      () =>
                                          controller.isDocumnatAvailable.isTrue
                                              ? buildFilePicker(context)
                                              : const SizedBox(),
                                    ),
                                    SizedBox(height: 2.h),
                                    Obx(
                                      () => controller
                                              .isDocumnatAvailable.isTrue
                                          ? Visibility(
                                              visible: controller
                                                  .fileName.isNotEmpty,
                                              child: ListView.builder(
                                                shrinkWrap: true,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                itemCount:
                                                    controller.fileName.length,
                                                itemBuilder: (context, index) =>
                                                    _buildListItem(index),
                                              ),
                                            )
                                          : const SizedBox(),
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
              ),
              buildSubmitButton(),
            ],
          ),
        ));
  }

  buildFilePicker(context) {
    return SizedBox(
      width: 85.w,
      height: 14.h,
      child: GestureDetector(
        onLongPress: () {
          controller.clicked.value = true;
        },
        onLongPressEnd: (d) {
          controller.clicked.value = false;
        },
        onTap: () async {
          if (controller.meFile.length < 5) {
            showUploadDialog(context);
          } else {
            AppToasts.showError("Upload limited to 5 files".tr);
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: CustomColors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: CustomColors.grey.withOpacity(0.2),
            ),
            boxShadow: [
              BoxShadow(
                spreadRadius: 2,
                blurRadius: 6,
                color: CustomColors.grey.withOpacity(0.2),
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Center(
            child: Column(
              children: [
                SizedBox(
                  height: 2.5.h,
                ),
                const Icon(
                  Icons.upload_file,
                  color: CustomColors.primery,
                ),
                Text(
                  "Click to Upload".tr,
                  style: GoogleFonts.poppins(
                      fontSize: CustomSizes.font_12, color: CustomColors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showUploadDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return UploadDialogFile(
          onUpload: () async {
            await _pickFile();
          },
          title: 'Note info:'.tr,
          contentTexts: [
            'You can send videos, images, audio, files, PDFs, and documents.'
                .tr,
            'Each file must not exceed 50 MB'.tr,
            'You can only select up to 5 files.'.tr,
          ],
        );
      },
    );
  }

  buildSubmitButton() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: CustomNormalButton(
        text: 'Submit Report'.tr,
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
          if (controller.isDocumnatAvailable.value &&
              controller.selectedFile.isEmpty) {
            AppToasts.showError("Please add Documnats".tr);
          } else {
            if (!controller.check()) {
              // Form is valid, proceed with actions
              AppToasts.showError("Please fill all the required fields".tr);
            }
          }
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
        "Create Report".tr,
        style: GoogleFonts.poppins(
          color: CustomColors.grey,
          fontSize: CustomSizes.font_14,
        ),
      ),

      leadingWidth: 15.w,
    );
  }

  void removeAttachment(int index) {
    controller.meFile.removeAt(index);
    controller.fileName.removeAt(index);
    controller.fileSize.removeAt(index);
  }

  Widget _buildListItem(int index) {
    final String leadIcon = _getLeadIcon(controller.fileExtension[index]);

    return ListTile(
      leading: SvgPicture.asset(leadIcon),
      trailing: _buildTrailingIcon(index),
      title: SingleChildScrollView(
        child: Align(
          alignment: Alignment.centerLeft,
          child: Column(
            children: [
              _buildFileInfo(
                  controller.fileName[index], controller.fileSize[index]),
              _buildFileSizeWarning(controller.fileSize[index]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFileSizeWarning(double fileSize) {
    if (fileSize > 50000) {
      return Padding(
        padding: EdgeInsets.only(right: 39.w),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            border: Border.all(color: Colors.red),
            borderRadius: BorderRadius.all(Radius.circular(1.w)),
          ),
          child: Text(
            "Too large".tr,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildTrailingIcon(int index) {
    return GestureDetector(
      onTap: () {
        removeAttachment(index);
      },
      child: SvgPicture.asset(
        Assets.icons.cancel,
        colorFilter: const ColorFilter.mode(CustomColors.red, BlendMode.srcIn),
      ),
    );
  }

  Widget _buildFileInfo(String fileName, double fileSize) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "${fileName.length > 30 ? fileName.substring(0, 10).split(".")[0] : fileName.split(".")[0]}\n${fileSize.toStringAsFixed(1)} KB",
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  String _getLeadIcon(String extension) {
    switch (extension) {
      case 'mp4':
        return Assets.icons.video;
      case 'm4a':
      case 'mp3':
      case 'aac':
        return Assets.icons.voice;
      case 'jpeg':
      case 'jpg':
      case 'png':
        return Assets.icons.image;
      default:
        return Assets.icons.paper;
    }
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      final myRaw = File(result.files.single.path!);
      final size = await myRaw.length() / 1024; // Size in KB

      // Validate file size before adding to the list
      const int maxSizeInBytes = 50000; // 50 MB

      if (size <= maxSizeInBytes) {
        Uint8List myfile = await myRaw.readAsBytes();
        String base64String = base64Encode(myfile);
        getFileType(myRaw);
        final PlatformFile pickedFile = PlatformFile(
          path: result.files.single.path,
          name: result.files.single.name,
          size: size.toInt(),
          bytes: myfile,
        );

        handleFilePickedSuccess(pickedFile);
        controller.meFile.add(base64String);
        controller.fileName.add(result.files.single.name);
        controller.fileSize.add(size);
      } else {
        controller.uploaded = false;
        AppToasts.showError("File Too Large".tr);
      }
    }
  }

  void handleFilePickedSuccess(PlatformFile pickedFile) {
    // Move the async code outside of setState
    _handleFilePickedSuccess(pickedFile);
  }

  Future<void> _handleFilePickedSuccess(PlatformFile pickedFile) async {
    controller.selectedFile.add(pickedFile);

    // Call setState to update the state
  }

  void getFileType(File file) {
    final String fileN = file.path;
    final String fileExt = fileN.split('.').last.toLowerCase();

    controller.fileExtension.add(fileExt);
  }
}
