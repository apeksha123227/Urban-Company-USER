import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20Up/SignUp_Screen.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/utils/Utils.dart';
import 'package:urban_company/widgets/Custom_Appbar.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_EditText.dart';
import 'package:urban_company/widgets/Custom_StrokButton.dart';
import 'package:urban_company/widgets/Custom_Text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../Sign In/SignIn_Screen.dart';
import 'SignUp_Controller.dart';

class SignUp_Screen extends StatelessWidget {
  SignUp_Screen({super.key});

  final controller = Get.put(SignUp_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      appBar: Custom_Appbar.SignIn_SigUP_Appbar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  Custom_Text.text_Bold_28("Create Your Account"),
                  SizedBox(height: 10),
                  Custom_Text.text_Regular_16(
                    "Join NeatNest and enjoy hassle-free home services at your convenience.",
                    App_colors.black,
                  ),
                  SizedBox(height: 40),
                  Custom_EditText(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(15),
                      child: SvgPicture.asset(
                        "assets/images/user.svg",
                        height: 10,
                        width: 10,
                      ),
                    ),

                    hintText: "Name",
                    controller: controller.textEditingControlle_User,
                  ),
                  SizedBox(height: 20),
                  Custom_EditText(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(15),
                      child: SvgPicture.asset(
                        "assets/images/email.svg",
                        height: 10,
                        width: 10,
                      ),
                    ),
                    hintText: "Email",
                    validator: (value) {
                      return Utils.isValidEmail(value!.trim());
                    },
                    controller: controller.textEditingControlle_Email,
                  ),
                  SizedBox(height: 20),
                  Obx(() {
                    return Custom_EditText(
                      obscureText: controller.isPasswordHidden.value,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(
                          "assets/images/Lock.svg",
                          height: 10,
                          width: 10,
                        ),
                      ),
                      suffixIcon: InkWell(
                        onTap: () {
                          controller.togglePassword();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          /* child: SvgPicture.asset(
                              "assets/images/Hide.svg",
                              height: 10,
                              width: 10,
                            ),*/
                          child: Icon(
                            controller.isPasswordHidden.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: App_colors.hintText,
                          ),
                        ),
                      ),
                      hintText: "Password",
                      controller: controller.textEditingController_Password,
                    );
                  }),

                  SizedBox(height: 20),
                  Custom_Button(
                    text: "Create Account ",
                    onClick: () {
                      controller.checkEmail();
                    },
                  ),
                  SizedBox(height: 40),
                  Custom_Text.text_Regular_16(
                    "Or continue with",
                    App_colors.black,
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          border: Border.all(
                            color: Colors.grey.shade200,
                            width: 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: SvgPicture.asset("assets/images/facebook.svg"),
                        ),
                      ),
                      SizedBox(width: 15),

                      InkWell(
                        onTap: () {
                          controller.authController.googleLogin();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            border: Border.all(
                              color: Colors.grey.shade200,
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: SvgPicture.asset("assets/images/google.svg"),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Custom_Text.text_Regular_16(
                    "Already have an account?",
                    App_colors.black,
                  ),
                  SizedBox(height: 15),
                  Custom_StrokButton(
                    text: "Sign In",
                    onClick: () {
                      //                    FocusScope.of(context).unfocus();
                      Get.to(SignIn_Screen());
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
