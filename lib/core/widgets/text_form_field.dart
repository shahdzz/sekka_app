import 'package:flutter/material.dart';
import 'package:sekka_app/core/theme/colors.dart';

class TextFormFieldd extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;
  final String hintText;
  final String label;
  final bool? isObscureText;
  final Widget? prefixIcon;
  final Color? fillColor;
  final TextAlign textAlign;

  const TextFormFieldd({
    super.key,
    this.contentPadding,
    this.focusedBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintStyle,
    required this.hintText,
    this.isObscureText,
    this.prefixIcon,
    this.fillColor,
    required this.label,
    required this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: ColorsManger.lightGrey,
      textAlign: textAlign,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        isDense: true,
        hintText: hintText,
        labelText: label,
        prefixIcon: prefixIcon,
        fillColor: fillColor ?? Colors.white,
        filled: false,
        labelStyle: TextStyle(
          fontFamily: "Cairo",
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: Color(0xFFBAABAB),
        ),
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        hintStyle:
            hintStyle ??
            TextStyle(
              fontFamily: "Cairo",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: ColorsManger.lightGrey,
            ),
        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: ColorsManger.prime, width: 1),
              borderRadius: BorderRadius.circular(20),
            ),
        enabledBorder:
            enabledBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: ColorsManger.lightGrey, width: 1),
              borderRadius: BorderRadius.circular(20),
            ),
      ),
      obscureText: isObscureText ?? false,
      style:
          inputTextStyle ??
          TextStyle(
            fontFamily: "Cairo",
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: const Color.fromARGB(255, 37, 37, 37),
          ),
    );
  }
}
