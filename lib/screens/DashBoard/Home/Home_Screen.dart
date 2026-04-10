import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_company/screens/DashBoard/DashBoard_Controller.dart';
import 'package:urban_company/screens/DashBoard/Home/Home_Controller.dart';

class Home_Screen extends StatelessWidget {
   Home_Screen({super.key});
  final controller=Get.put(Home_Controller());


  @override
  Widget build(BuildContext context) {
    return  Scaffold();
  }
}

