import 'package:flutter/material.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Text.dart';

class Custom_Button extends StatelessWidget {
  final String text;
  final VoidCallback onClick;

  Custom_Button({super.key, required this.text, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          onClick();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: App_colors.orange,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Custom_Text.Button_Text(text, Colors.white),
      ),
    );
  }
}
