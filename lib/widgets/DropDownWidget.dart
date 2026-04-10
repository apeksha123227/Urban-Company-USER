/*

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/utils/App_colors.dart';

class DropDownWidget extends StatelessWidget {
  final RxString value;
  final List<String> options;


  const DropDownWidget({
    super.key,
    required this.value,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: App_colors.hintText.withOpacity(0.20),
              blurRadius: 6,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: DropdownButtonFormField<String>(
          value: value.value,
         isExpanded: false,
         // menuMaxHeight: 250,
          style: const TextStyle(
            color: App_colors.black,
            fontFamily: 'OpenSans',
            fontSize: 15,
          ),
          onChanged: (newValue) => value.value = newValue ?? '',
          items: options.map((option) {
            return DropdownMenuItem(
              value: option,
              child: Text(option),
            );
          }).toList(),
          decoration: InputDecoration(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DropDownWidget extends StatelessWidget {
  final RxString value;
  final List<String> options;
  final String hint;

  const DropDownWidget({
    super.key,
    required this.value,
    required this.options,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => InkWell(
        onTap: () => _openDialog(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: App_colors.hintText.withOpacity(0.20),
                blurRadius: 6,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value.value.isEmpty ? hint : value.value,
                style: const TextStyle(
                  color: App_colors.black,
                  fontFamily: 'OpenSans',
                  fontSize: 15,
                ),
              ),
               SvgPicture.asset(
                "assets/images/downArrow.svg",
                height: 7,
                width: 7,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          width: 250,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: options.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Center(child: Text(options[index])),
                onTap: () {
                  value.value = options[index];
                  Get.back();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}