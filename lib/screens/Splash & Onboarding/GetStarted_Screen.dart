import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_StrokButton.dart';
import 'package:urban_company/widgets/Custom_Text.dart';

import '../Sign In Sign Up/Sign In/SignIn_Screen.dart';
import '../Sign In Sign Up/Sign Up/SignUp_Screen.dart';

class GetStarted_Screen extends StatelessWidget {
  GetStarted_Screen({super.key});

  //final controller = Get.put(GetStarted_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  color: App_colors.orange,
                  child: Center(
                    child: Image.asset(
                      "assets/images/getStartedIcon.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

              Expanded(flex: 2, child: Container()),
            ],
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.50,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              // margin: EdgeInsets.only(top: 25),
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 45),
                    Text(
                      "Let’s Make Your\nHome Shine!",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'OpenSans',
                        color: App_colors.black,
                      ),
                    ),
                    SizedBox(height: 10),

                    Custom_Text.text_Regular_16(
                      "Sign up now and book your first service today.\nYour perfect cleaning experience awaits!",
                      App_colors.blackLight,
                    ),
                    SizedBox(height: 40),
                    Column(
                      children: [
                        /*   SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Get.to(SignIn_Screen());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: App_colors.orange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: */
                        /*Text(
                            "Sign In",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontFamily: 'OpenSans',
                              fontWeight: FontWeight.w600,
                            ),
                          ),*/
                        /* Custom_Text.Button_Text(
                              "Sign In",
                              Colors.white,
                            ),
                          ),
                        ),*/
                        Custom_Button(
                          text: "Sign In",
                          onClick: () {
                            Get.to(SignIn_Screen());
                          },
                        ),

                        SizedBox(height: 10),
                        Custom_StrokButton(
                          text: "Create a New Account",
                          onClick: () {
                            Get.to(SignUp_Screen());
                          },
                        ),
                       /* SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Get.to(SignUp_Screen());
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
                            child: *//* Text(
                            "Create a New Account",
                            style: TextStyle(
                              color: App_colors.orange,
                              fontSize: 12,
                              fontFamily: 'OpenSans',
                              fontWeight: FontWeight.w600,
                            ),
                          ),*//* Custom_Text.Button_Text(
                              "Create a New Account",
                              App_colors.orange,
                            ),
                          ),
                        ),*/
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
