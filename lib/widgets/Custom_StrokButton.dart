import 'package:flutter/material.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Text.dart';

class Custom_StrokButton extends StatelessWidget {
  final String text;
  final VoidCallback onClick;

  Custom_StrokButton({super.key, required this.text, required this.onClick});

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
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(
                width: 1,
                color: App_colors.orange,
              ),
            ),
          ),
        child: Custom_Text.Button_Text(text,  App_colors.orange),
      ),
    );
  }
}
