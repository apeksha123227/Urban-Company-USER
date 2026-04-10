import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:urban_company/widgets/Custom_Text.dart';
import 'package:urban_company/utils/App_colors.dart';

class Custom_Row extends StatelessWidget {
  final String text;
  final String image;
  final VoidCallback onClick;
  final Color? color;

  Custom_Row({
    super.key,
    required this.image,
    required this.text,
    required this.onClick,
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: App_colors.hintText.withOpacity(0.20),
              blurRadius: 06,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              SvgPicture.asset(image),
              SizedBox(width: 21),
              Custom_Text.text_Medium_16(text),
              Spacer(),
              SvgPicture.asset("assets/images/viewArrowProfile.svg"),
            ],
          ),
        ),
      ),
    );
  }
}
