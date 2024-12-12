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
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(7.w, 3.w, 7.w, 0),
              child: Column(
                children: [
                  SizedBox(height: 2.h),

                  // Progress Navigation Bar
                  Obx(() => ProgressNavigationBar(
                    currentStep: controller.currentStep.value,
                    totalSteps: 4,
                  )),

                  SizedBox(height: 2.h),
                  buildHeaderText('State your report'.tr, CustomColors.black,
                      CustomSizes.font_12),
                  SizedBox(height: 1.h),
                  buildHeaderText(
                      'your report will remain anonymous throughout the process'
                          .tr,
                      CustomColors.grey,
                      CustomSizes.font_10),
                  SizedBox(height: 2.h),
                  buildHeaderText('your Personal profile'.tr,
                      CustomColors.primery, CustomSizes.font_12),

                  // Conditional form fields based on currentStep
                  Obx(() {
                    if (controller.currentStep.value == 1) {
                      return Column(
                          children: [
                            buildTextFormBuilder(
                              "First name".tr,
                              controller.firstName,
                              false,
                              maxLength: 30,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.deny(RegExp('[0-9]')),
                              ],
                            ),
                            buildTextFormBuilder(
                              "Middle name".tr,
                              controller.middleName,
                              false,
                              maxLength: 30,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.deny(RegExp('[0-9]')),
                              ],
                            ),
                            buildTextFormBuilder(
                              "Last name".tr,
                              controller.lastName,
                              false,
                              maxLength: 30,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.deny(RegExp('[0-9]')),
                              ],
                            ),
                          ],
                      );
                    }
                    return const SizedBox();
                  }),

                  // Step 2: Display the Radio Groups and Text Fields for Step 2
                  Obx(() {
                    if (controller.currentStep.value == 2) {
                      return Column(
                        children: [
                          buildRadioGroup(
                            'Make sure that what you are Reporting is a crime of corruption'
                                .tr,
                            'my_language',
                            ['Yes It is'.tr, 'I am not sure'.tr],
                                (value) => controller.isCorrupation.value =
                                value == "Yes It is".tr,
                          ),
                          buildRadioGroup(
                            'Make sure that the information you indicate is not provided to any other party'
                                .tr,
                            'Referred',
                            ['Not Referred'.tr, 'Referred to judicial institutions'.tr],
                                (value) =>
                            controller.isRefered.value = value == "Not Referred".tr,
                          ),
                          buildHeaderText('Briefly write the information you Report'.tr,
                              CustomColors.primery, CustomSizes.font_12),
                          buildTextFormBuilder("Detail".tr, controller.detail, true,
                              maxLength: 100, maxLines: 3),
                          buildHeaderText(
                              'The full name of the person directly concerned with the Report'
                                  .tr,
                              CustomColors.primery,
                              CustomSizes.font_12),
                          buildTextFormBuilder(
                            "Full name".tr,
                            controller.fullname,
                            true,
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.deny(RegExp('[0-9]')),
                            ],
                          ),
                          buildHeaderText('The address of the person'.tr,
                              CustomColors.primery, CustomSizes.font_12),
                          buildTextFormBuilder(
                              "Residential address".tr, controller.address, true),
                          buildTextFormBuilder(
                              "Workplace/Institution".tr, controller.workplace, true),
                          buildTextFormBuilder(
                            "Phone number".tr,
                            maxLength: 10,
                            controller.phone,
                            false,
                            inputFormatters: [
                              PhoneNumberInputFormatter(maxLength: 10),
                            ],
                          ),
                        ],
                      );
                    }
                    return const SizedBox();
                  }),

                  // Step 3: Conditional form fields for associated parties and evidence
                  Obx(() {
                    if (controller.currentStep.value == 3) {
                      return Column(
                        children: [
                          buildHeaderText(
                            'Names and addresses of other associated parties to whom the suggestion of corruption applies'
                                .tr,
                            CustomColors.primery,
                            CustomSizes.font_12,
                          ),
                          buildTextFormBuilder(
                            "Associated parties".tr,
                            controller.associated,
                            false,
                            maxLength: 100,
                            maxLines: 3,
                          ),
                          buildRadioGroup(
                            'Indicate where the commission can find physical and documented or digital evidence'
                                .tr,
                            'I know',
                            ['I know'.tr, 'I do not know'.tr],
                                (value) {
                              if (value == "I know".tr) {
                                controller.isevidenceAvailable.value = true;
                              } else {
                                controller.evidence.clear();
                                controller.isevidenceAvailable.value = false;
                              }
                            },
                          ),
                          Obx(() => controller.isevidenceAvailable.isTrue
                              ? buildTextFormBuilder(
                            "Evidence".tr,
                            controller.evidence,
                            controller.isevidenceAvailable.value ? true : false,
                            maxLength: 100,
                            maxLines: 3,
                          )
                              : const SizedBox()),
                          buildRadioGroup(
                            'If there are documents that will help the commission'.tr,
                            'Yes',
                            ['Yes'.tr, 'No'.tr],
                                (value) {
                              if (value == "Yes".tr) {
                                controller.isDocumnatAvailable.value = true;
                              } else {
                                controller.isDocumnatAvailable.value = false;
                              }
                            },
                          ),
                          Obx(
                                () => controller.isDocumnatAvailable.isTrue &&
                                controller.selectedFile.length < 5
                                ? buildFilePicker(context)
                                : const SizedBox(),
                          ),
                          SizedBox(height: 2.h),
                          Obx(
                                () => controller.isDocumnatAvailable.isTrue
                                ? Visibility(
                              visible: controller.fileName.isNotEmpty,
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: controller.fileName.length,
                                itemBuilder: (context, index) =>
                                    _buildListItem(index),
                              ),
                            )
                                : const SizedBox(),
                          ),
                        ],
                      );
                    }
                    return const SizedBox();
                  }),

                  // Step 4: Review the user's input with enhanced UI
                  Obx(() {
                    if (controller.currentStep.value == 4) {
                      return Column(
                        children: [
                          buildHeaderText('Please review the information below:'.tr,
                              CustomColors.primery, CustomSizes.font_14),
                          SizedBox(height: 2.h),
                          // Card-like container for user inputs
                          buildInputReviewCard('First Name', controller.firstName.text),
                          buildInputReviewCard('Middle Name', controller.middleName.text),
                          buildInputReviewCard('Last Name', controller.lastName.text),
                          buildInputReviewCard('Report Detail', controller.detail.text),
                          buildInputReviewCard('Full Name of Concerned Person', controller.fullname.text),
                          buildInputReviewCard('Residential Address', controller.address.text),
                          buildInputReviewCard('Workplace/Institution', controller.workplace.text),
                          buildInputReviewCard('Phone Number', controller.phone.text),
                          buildInputReviewCard('Associated Parties', controller.associated.text),
                          buildInputReviewCard('Evidence', controller.evidence.text),
                          SizedBox(height: 3.h),
                          buildSubmitButton(), // Reusing the existing submit button
                        ],
                      );
                    }
                    return const SizedBox();
                  }),

                  // Navigation buttons
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Previous Button (only show in steps 2-4)
                        if (controller.currentStep.value > 1)
                          ElevatedButton(
                            onPressed: () {
                              controller.currentStep.value--;
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h), backgroundColor: CustomColors.secondary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            child: Text('Previous'.tr,
                                style: TextStyle(fontSize: CustomSizes.font_12)),
                          ),
                        // Next Button (only show in steps 1-3)
                        if (controller.currentStep.value < 4)
                          ElevatedButton(
                            onPressed: () {
                              controller.currentStep.value++;
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h), backgroundColor: CustomColors.primery,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            child: Text('Next'.tr,
                                style: TextStyle(fontSize: CustomSizes.font_12, color: CustomColors.white)),
                          ),

                      ],
                    );
                  }),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInputReviewCard(String label, String value) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 1.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(2.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: CustomSizes.font_9, fontWeight: FontWeight.normal),
            ),
            Flexible(
              child: Text(
                value,
                style: TextStyle(fontSize: CustomSizes.font_12, color: CustomColors.grey),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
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
          if (controller.selectedFile.length < 5) {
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

  void removeAttachment(int index) {
    controller.meFile.removeAt(index);
    controller.fileName.removeAt(index);
    controller.fileSize.removeAt(index);
    controller.selectedFile.removeAt(index);
  }

  Widget _buildListItem(int index) {
    // Get the lead icon based on the file extension
    String leadIcon = _getLeadIcon(controller.fileExtension[index]);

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
    FilePickerResult? result =
        await FilePicker.platform.pickFiles(allowMultiple: true);

    if (result != null && result.files.isNotEmpty) {
      if (result.files.length > 5) {
        AppToasts.showError("You can select up to 5 files only".tr);
        return;
      }

      for (PlatformFile file in result.files) {
        if (file.path != null) {
          final myRaw = File(file.path!);
          final size = await myRaw.length() / 1024; // Size in KB

          // Validate file size before adding to the list
          const int maxSizeInBytes = 50000; // 50 MB

          if (size <= maxSizeInBytes) {
            Uint8List myfile = await myRaw.readAsBytes();
            String base64String = base64Encode(myfile);
            getFileType(myRaw);
            final PlatformFile pickedFile = PlatformFile(
              path: file.path,
              name: file.name,
              size: size.toInt(),
              bytes: myfile,
            );

            handleFilePickedSuccess(pickedFile);
            controller.meFile.add(base64String);
            controller.fileName.add(file.name);
            controller.fileSize.add(size);
          } else {
            controller.uploaded = false;
            AppToasts.showError("File Too Large".tr);
          }
        }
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
            if (!controller.validateForm()) {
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

  Widget buildHeaderText(String text, Color color, double fontSize) {
    return SizedBox(
      width: 85.w,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: fontSize,
        ),
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget buildTextFormBuilder(
      String labelText, TextEditingController controller, bool isMandatory,
      {int maxLength = 30,
      int maxLines = 1,
      List<TextInputFormatter> inputFormatters = const []}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          TextFormBuilder(
            isMandatory: isMandatory,
            maxlength: maxLength,
            maxline: maxLines,
            inputFormatters: inputFormatters,
            labelText: labelText,
            controller: controller,
            hint: labelText,
            showClearButton: false,
            autoFocus: false,
            onChanged: (value) {},
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget buildRadioGroup(String text, String name, List<String> options,
      Function(String?) onChanged) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: 70.w,
              child: Text(
                text,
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
                fontSize: CustomSizes.font_14,
              ),
            ),
          ],
        ),
        FormBuilderRadioGroup(
          name: name,
          activeColor: CustomColors.primery,
          validator:
              ValidationBuilder().required('this field is required'.tr).build(),
          decoration: InputDecoration(
            labelStyle: GoogleFonts.poppins(
              color: CustomColors.primery,
              fontWeight: FontWeight.bold,
              fontSize: CustomSizes.font_12,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            ),
          ),
          onChanged: onChanged,
          options: options
              .map((lang) => FormBuilderFieldOption(
                    value: lang,
                    child: Text(
                      lang,
                      style: GoogleFonts.poppins(
                        color: CustomColors.grey,
                        fontSize: CustomSizes.font_12,
                      ),
                    ),
                  ))
              .toList(growable: false),
        ),
        SizedBox(height: 2.h),
      ],
    );
  }
}

class ProgressNavigationBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const ProgressNavigationBar({
    Key? key,
    required this.currentStep,
    required this.totalSteps,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 35.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(totalSteps, (index) {
          final isActive = index + 1 <= currentStep;
          return Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: isActive ? CustomColors.primery : Colors.grey,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (index < totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: isActive ? Colors.green : Colors.grey,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
