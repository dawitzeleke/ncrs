// ignore_for_file: deprecated_member_use

import 'package:ecis/config/themes/app_theme.dart';
import 'package:ecis/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bounce/flutter_bounce.dart';

import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class TextFormBuilder extends StatefulWidget {
  const TextFormBuilder({
    Key? key,
    required this.hint,
    this.labelText,
    this.isPassword,
    this.moreInstructions,
    required this.controller,
    this.autoFocus,
    required this.isMandatory,
    this.validator,
    this.focusNode,
    this.keyboardType,
    this.maxline,
    this.maxlength,
    this.inputFormatters,
    required this.showClearButton,
    this.onChanged, // Added onChanged callback
    this.onTap, // Added onChanged callback
  }) : super(key: key);

  final String hint;
  final String? labelText;
  final int? maxline;
  final int? maxlength;
  final bool? isPassword;
  final bool showClearButton;
  final List<String>? moreInstructions;
  final TextEditingController controller;
  final bool? autoFocus;
  final bool isMandatory;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged; // Callback when the text changes
  final String? Function(String?)? validator;
  final VoidCallback? onTap; // Callback when the text changes

  @override
  State<TextFormBuilder> createState() => _TextInputLoginState();
}

class _TextInputLoginState extends State<TextFormBuilder> {
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    // widget.controller.addListener(() {
    //   setState(() {
    //     widget.showClearButton = widget.controller.text.isNotEmpty;
    //   });
    // });

    if (widget.focusNode != null) {
      widget.focusNode!.addListener(_onFocusChange);
    }
  }

  void _onFocusChange() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormBuilderTextField(
          maxLines: widget.maxline,
          inputFormatters: widget.inputFormatters,
          maxLength: widget.maxlength,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          textInputAction: TextInputAction.next,
          cursorColor: CustomColors.primery,
          controller: widget.controller,
          autofocus: widget.autoFocus ?? false,
          style: GoogleFonts.roboto(
            color: CustomColors.lightBlack,
            fontSize: checkIsPassword()
                ? CustomSizes.font_14 * 0.9
                : CustomSizes.font_12,
          ),
          obscureText: checkIsPassword(),
          obscuringCharacter: '⬤',
          //obscuringCharacter: '\u2022', // Customize the obscuring character
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(
              bottom: checkIsPassword()
                  ? CustomSizes.mp_v_1 * 1.2
                  : CustomSizes.mp_v_1 / 2,
              top: CustomSizes.mp_v_1 / 2,
            ),
            labelText: widget.labelText,
            hintText: _isFocused ? null : widget.hint,
            hintStyle: GoogleFonts.roboto(
                color: CustomColors.grey, fontSize: CustomSizes.font_12),
            labelStyle: GoogleFonts.roboto(
                color: CustomColors.lightGrey, fontSize: CustomSizes.font_12),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            suffixIconConstraints: BoxConstraints(
              maxWidth: CustomSizes.icon_size_10,
              maxHeight: CustomSizes.icon_size_10,
            ),
            suffixIcon: widget.showClearButton || widget.isMandatory
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.showClearButton)
                        Bounce(
                          onPressed: () {
                            setState(() {
                              widget.controller.clear();
                              _isFocused = false;
                            });
                          },
                          duration: const Duration(milliseconds: 120),
                          child: Padding(
                              padding: EdgeInsets.only(top: CustomSizes.mp_v_1),
                              child: Icon(Icons.cancel)),
                        ),
                      if (widget.isMandatory)
                        Text(
                          "*",
                          style: TextStyle(
                              color: CustomColors.darkRed,
                              fontSize: CustomSizes.font_14),
                        ),
                    ],
                  )
                : null,
            disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
            border: UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.black,
              ),
            ),
          ),
          onChanged: (value) {
            setState(() {
              _isFocused = value!.isNotEmpty;
            });
            if (widget.onChanged != null) {
              widget.onChanged!(value!); // Call the onChanged callback
            }
          },
          onTap: widget.onTap,
          name: '',
        ),

        ///
        checkIsPassword()
            ? Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: CustomSizes.mp_v_1,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      checkHasMoreInstructions()
                          ? buildMoreInstructions()
                          : const SizedBox(),
                      buildHideUnhideButton()
                    ],
                  ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }

  bool checkIsPassword() {
    if (widget.isPassword != null) {
      if (widget.isPassword!) {
        return true;
      }
    }
    return false;
  }

  bool checkHasMoreInstructions() {
    if (widget.moreInstructions != null) {
      return true;
    }
    return false;
  }

  buildHideUnhideButton() {
    return MaterialButton(
      onPressed: () {},
      padding: EdgeInsets.only(
        left: CustomSizes.mp_w_2,
        right: CustomSizes.mp_w_1 / 2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.cancel),
          SizedBox(
            width: CustomSizes.mp_w_1,
          ),
          Text(
            "Hidden",
            style: GoogleFonts.roboto(
              color: CustomColors.lightGrey,
            ),
          ),
        ],
      ),
    );
  }

  buildMoreInstructions() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(right: CustomSizes.mp_w_4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            widget.moreInstructions!.length,
            (index) => Text(
              widget.moreInstructions!.elementAt(index),
              style: GoogleFonts.roboto(
                color: CustomColors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
