import 'package:flutter/material.dart';
import 'package:urban_company/utils/App_colors.dart';

class Custom_EditText extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  Widget? prefixIcon;
  Widget? suffixIcon;
  bool obscureText;

  /*VoidCallback? onTap;
  bool? readOnly;
  bool? enabled;*/
  int? length;
  TextInputType? keyboardType;
  final String? Function(String?)? validator;

  Custom_EditText({
    super.key,
    required this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.length,
    /*this.onTap,
    this.readOnly,
    this.enabled,*/
    this.obscureText = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: App_colors.hintText.withOpacity(0.20),
            blurRadius: 06,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: TextSelectionTheme(
        data: TextSelectionThemeData(
          cursorColor: App_colors.hintText,
          selectionHandleColor: App_colors.hintText,
          selectionColor: App_colors.hintText.withOpacity(0.3),
        ),
        child: TextFormField(
          validator: validator,
          cursorColor: App_colors.hintText,
          controller: controller,
          obscureText: obscureText,
          maxLength: length,
          keyboardType: keyboardType,
          /*  readOnly: false,
          enabled: enabled,
          onTap: onTap,*/
          style: TextStyle(
            color: App_colors.black,
            fontFamily: 'OpenSans',
            fontSize: 15,
          ),
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            counterText: "",
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            hintText: hintText,
            hintStyle: TextStyle(
              color: App_colors.hintText,
              fontFamily: 'OpenSans',
              fontSize: 15,
            ),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }
}
