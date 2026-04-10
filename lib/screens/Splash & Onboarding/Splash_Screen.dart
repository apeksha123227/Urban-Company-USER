import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:urban_company/screens/Splash & Onboarding/Splash_Controller.dart';


class Splash_Screen extends StatelessWidget {
   Splash_Screen({super.key});

  final controller = Get.put(Splash_Controller());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SvgPicture.asset("assets/images/splash.svg")),
    );
  }
}
