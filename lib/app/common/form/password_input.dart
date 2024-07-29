// ignore_for_file: deprecated_member_use

import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class Passwordinput extends StatefulWidget {
  const Passwordinput({
    super.key,
    required this.hint,
    this.maxLength,
    this.isPassword = false,
    required this.controller,
    this.validator,
    this.moreInstructions,
    required this.autofocus,
    this.focusNode,
    this.textInputAction,
    this.keyboardType = TextInputType.text,
    this.onChanged, // Added onChanged callback
  });

  final String hint;
  final bool isPassword;
  final bool autofocus;
  final int? maxLength;
  final TextEditingController controller;
  final TextInputAction? textInputAction;

  final List<String>? moreInstructions;

  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final void Function(String)? onChanged; // Callback when the text changes

  @override
  State<Passwordinput> createState() => _TextInputLoginState();
}

class _TextInputLoginState extends State<Passwordinput> {
  bool _isFocused = false;
  bool isPasswordVisible = false; // Added property

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      setState(() {});
    });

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
        TextFormField(
          textInputAction: widget.textInputAction,
          inputFormatters: [
            if (widget.isPassword)
              FilteringTextInputFormatter.deny(
                  RegExp(r'\s')), // Deny spaces only if isPassword is true
          ],

          maxLength: widget.maxLength,
          cursorColor: CustomColors.primery,
          controller: widget.controller,
          keyboardType: widget.keyboardType,

          autofocus: widget.autofocus,

          style: GoogleFonts.poppins(
              color: CustomColors.primery,
              fontWeight: FontWeight.bold,
              fontSize: CustomSizes.font_12),

          obscureText: checkIsPassword() ? !isPasswordVisible : false,
          obscuringCharacter: '⬤',
          //obscuringCharacter: '\u2022', // Customize the obscuring character
          decoration: InputDecoration(
            prefixIconConstraints: BoxConstraints(
              minWidth: CustomSizes.icon_size_10,
            ),
            prefixIcon: checkIsPassword()
                ? const Icon(
                    Icons.lock,
                    color: CustomColors.primery,
                  )
                : const Icon(
                    Icons.person,
                    color: CustomColors.primery,
                  ),
            suffixIcon:
                checkIsPassword() ? buildHideUnhideButton() : const SizedBox(),
            labelText: _isFocused ? widget.hint : null,
            hintText: _isFocused ? null : widget.hint,
            hintStyle: GoogleFonts.poppins(
              color: CustomColors.black,
              fontSize: CustomSizes.font_12,
            ),
            labelStyle: GoogleFonts.poppins(
              color: CustomColors.grey,
              fontSize: CustomSizes.font_12,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            suffixIconConstraints: BoxConstraints(
              maxWidth: CustomSizes.icon_size_10,
              maxHeight: CustomSizes.icon_size_10,
            ),
            disabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
            border: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: CustomColors.lightGrey,
              ),
            ),
          ),
          onChanged: (value) {
            setState(() {
              _isFocused = value.isNotEmpty;
            });
            if (widget.onChanged != null) {
              widget.onChanged!(value); // Call the onChanged callback
            }
          },
          onTap: () {
            setState(() {
              _isFocused = true;
            });
            if (widget.focusNode != null) {
              // Request focus for the field
              FocusScope.of(context).requestFocus(widget.focusNode);
            }
            // Request focus for the password field when tapping
          },
          focusNode: widget.focusNode,
        ),
        checkHasMoreInstructions()
            ? Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: CustomSizes.mp_v_1,
                    bottom: CustomSizes.mp_v_1,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [buildMoreInstructions()],
                  ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }

  bool checkIsPassword() {
    if (widget.isPassword) {
      return true;
    }
    return false;
  }

  bool checkHasMoreInstructions() {
    if (widget.moreInstructions != null) {
      return true;
    }
    return false;
  }

  buildMoreInstructions() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(CustomSizes.mp_w_2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            widget.moreInstructions!.length,
            (index) => Text(
              widget.moreInstructions!.elementAt(index),
              style: GoogleFonts.poppins(
                color: CustomColors.grey,
                fontSize: CustomSizes.font_12,
              ),
            ),
          ),
        ),
      ),
    );
  }

  buildHideUnhideButton() {
    return MaterialButton(
      padding: EdgeInsets.only(
        left: CustomSizes.mp_w_2,
        right: CustomSizes.mp_w_1 / 2,
      ),
      onPressed: () {
        setState(() {
          isPasswordVisible =
              !isPasswordVisible; // Toggle the visibility of the password
        });
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Icon(
              isPasswordVisible
                  ? Icons.hide_source_outlined
                  : Icons.remove_red_eye,
              color:
                  isPasswordVisible ? CustomColors.primery : CustomColors.grey,
            ),
          ),
          SizedBox(
            width: CustomSizes.mp_w_1,
          ),
        ],
      ),
    );
  }
}
