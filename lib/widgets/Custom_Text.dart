import 'package:flutter/material.dart';
import 'package:urban_company/utils/App_colors.dart';

class Custom_Text extends StatelessWidget {
  final String text;
  final TextStyle textStyle;

  const Custom_Text({super.key, required this.text, required this.textStyle});

  factory Custom_Text.text_Bold_28(String text) {
    return Custom_Text(
      text: text,
      textStyle: TextStyle(
        color: App_colors.black,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        fontFamily: 'OpenSans',
      ),
    );
  }

  factory Custom_Text.text_Regular_16(String text, Color? textColor) {
    return Custom_Text(
      text: text,
      textStyle: TextStyle(
        color: textColor,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontFamily: 'OpenSans',
      ),
    );
  }
  factory Custom_Text.text_Regular_14(String text, Color? textColor) {
    return Custom_Text(
      text: text,
      textStyle: TextStyle(
        color: textColor,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: 'OpenSans',
      ),
    );
  }

  factory Custom_Text.text_Medium_16(String text) {
    return Custom_Text(
      text: text,
      textStyle: TextStyle(
        color: App_colors.black,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        fontFamily: 'OpenSans',
      ),
    );
  }  factory Custom_Text.text_Bold_19(String text) {
    return Custom_Text(
      text: text,
      textStyle: TextStyle(
        color: App_colors.black,
        fontSize: 19,
        fontWeight: FontWeight.w700,
        fontFamily: 'OpenSans',
      ),
    );
  }

  factory Custom_Text.Button_Text(String text, Color? textColor) {
    return Custom_Text(
      text: text,
      textStyle: TextStyle(
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        fontFamily: 'OpenSans',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(text, style: textStyle);
  }
}
