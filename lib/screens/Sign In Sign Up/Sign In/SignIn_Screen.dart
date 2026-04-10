import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/LoginWithEmail_Screen.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Appbar.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_Text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'SignIn_Controller.dart';

class SignIn_Screen extends StatelessWidget {
  SignIn_Screen({super.key});

  final controller = Get.put(SignIn_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Custom_Appbar.SignIn_SigUP_Appbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Custom_Text.text_Bold_28("Welcome to NeatNest!"),
              SizedBox(height: 10),
              Custom_Text.text_Regular_16(
                "Seamless home services at your fingertips. Choose your preferred login method to get started.",
                App_colors.black,
              ),
              SizedBox(height: 70),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset("assets/images/facebook.svg"),
                  SizedBox(width: 15),
                  Custom_Text.text_Medium_16("Continue with Facebook"),
                ],
              ),
              SizedBox(height: 40),
               InkWell(
                onTap: (){
                  print("Google login clicked");
                  controller.authController.googleLogin();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/images/google.svg"),
                      SizedBox(width: 15),
                      Custom_Text.text_Medium_16("Continue with Google"),
                    ],
                  ),
                ),
              ),
/*
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                ),
                onPressed: () {
                  print("Google login clicked");
                  controller.authController.googleLogin();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset("assets/images/google.svg"),
                    SizedBox(width: 15),
                    Custom_Text.text_Medium_16("Continue with Google"),
                  ],
                ),
              ),*/
              SizedBox(height: 40),
              Custom_Text.text_Regular_16("Or continue with", App_colors.black),
              SizedBox(height: 20),
              Custom_Button(
                text: "Sign In with Email",
                onClick: () {
                  Get.to(LoginWithEmail_Screen());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
