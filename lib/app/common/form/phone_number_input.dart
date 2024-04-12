// ignore_for_file: library_private_types_in_public_api

import 'package:ecis/config/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class PhoneNumberInput extends StatefulWidget {
  const PhoneNumberInput({
    super.key,
    required this.hint,
    required this.labelText,
    required this.controller,
    required this.onChanged,
    this.validator,
    this.moreInstructions,
    required this.focusNode,
    required this.isMandatory,
    this.autofocus = false,
  });

  final String hint;
  final String labelText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final FocusNode focusNode;
  final List<String>? moreInstructions;
  final void Function(String)? onChanged;
  final bool autofocus;
  final bool isMandatory;

  @override
  _PhoneNumberInputState createState() => _PhoneNumberInputState();
}

class _PhoneNumberInputState extends State<PhoneNumberInput> {
  bool _showClearButton = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      setState(() {
        _showClearButton = widget.controller.text.isNotEmpty;
      });
    });

    widget.focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {});
  }

  bool checkHasMoreInstructions() {
    if (widget.moreInstructions != null) {
      return true;
    }
    return false;
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          cursorColor: CustomColors.primery,
          autofocus: widget.autofocus,
          controller: widget.controller,
          textInputAction: TextInputAction.next,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            PhoneNumberInputFormatter(
                maxLength: 10), // Set maximum length to 10 characters
          ],
          style: GoogleFonts.poppins(
            color: CustomColors.black,
            fontWeight: FontWeight.bold,
            fontSize: CustomSizes.font_14,
          ),
          validator: widget.validator,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.phone),
            labelText: widget.labelText,
            hintText: _isFocused ? null : widget.hint,
            hintStyle: GoogleFonts.poppins(
              color: CustomColors.black,
              fontSize: CustomSizes.font_12,
            ),
            labelStyle: GoogleFonts.robotoSerif(
              color: CustomColors.black,
              fontWeight: FontWeight.bold,
              fontSize: CustomSizes.font_12,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            suffixIconConstraints: BoxConstraints(
              maxWidth: CustomSizes.icon_size_10,
              maxHeight: CustomSizes.icon_size_10,
            ),
            suffixIcon: _showClearButton || widget.isMandatory
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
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
              widget.onChanged!(value);
            }
          },
          onTap: () {
            setState(() {
              _isFocused = true;
            });

            // Request focus for the field
            FocusScope.of(context).requestFocus(widget.focusNode);
          },
          focusNode: widget.focusNode,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(
              top: CustomSizes.mp_v_1,
              bottom: CustomSizes.mp_v_1,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                checkHasMoreInstructions()
                    ? buildMoreInstructions()
                    : const SizedBox(),
              ],
            ),
          ),
        ),
      ],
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
}

class PhoneNumberInputFormatter extends TextInputFormatter {
  final int maxLength;

  PhoneNumberInputFormatter({required this.maxLength});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Remove any non-digit characters from the input
    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    // Apply maximum length restriction
    final limitedDigits = digitsOnly.length > maxLength
        ? digitsOnly.substring(0, maxLength)
        : digitsOnly;

    // Set the new value with the limited digits
    return TextEditingValue(
      text: limitedDigits,
      selection: TextSelection.collapsed(offset: limitedDigits.length),
    );
  }
}
