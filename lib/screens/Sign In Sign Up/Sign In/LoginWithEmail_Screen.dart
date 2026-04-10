import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20In/Forgot_Screen.dart';
import 'package:urban_company/screens/Sign%20In%20Sign%20Up/Sign%20Up/SignUp_Screen.dart';
import 'package:urban_company/utils/App_colors.dart';
import 'package:urban_company/utils/Utils.dart';
import 'package:urban_company/widgets/Custom_Appbar.dart';
import 'package:urban_company/widgets/Custom_Button.dart';
import 'package:urban_company/widgets/Custom_EditText.dart';
import 'package:urban_company/widgets/Custom_StrokButton.dart';
import 'package:urban_company/widgets/Custom_Text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'SignIn_Controller.dart';
import 'LoginWithEmail_Controller.dart';

class LoginWithEmail_Screen extends StatelessWidget {
  LoginWithEmail_Screen({super.key});

  final controller = Get.put(LoginWithEmail_Controller());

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
                  Custom_Text.text_Bold_28("Welcome Back!"),
                  SizedBox(height: 10),
                  Custom_Text.text_Regular_16(
                    "Sign in to manage your bookings and access top-rated home services effortlessly.",
                    App_colors.black,
                  ),
                  SizedBox(height: 40),
                  Custom_EditText(
                    validator: (value) {
                      return Utils.isValidEmail(value!.trim());
                    },
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(15),
                      child: SvgPicture.asset(
                        "assets/images/email.svg",
                        height: 10,
                        width: 10,
                      ),
                    ),

                    hintText: "Email",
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
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            customCheckbox(),
                            SizedBox(width: 10),
                            Custom_Text.text_Regular_16(
                              "Remember me",
                              App_colors.black,
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Get.to(Forgot_Screen());
                        },
                        child: Custom_Text.text_Regular_16(
                          "Forgot Password",
                          App_colors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Custom_Button(text: "Sign In ", onClick: () {
                    controller.checkEmail();

                  }),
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
                    "Don’t have an account?",
                    App_colors.black,
                  ),
                  SizedBox(height: 15),
                  Custom_StrokButton(
                    text: "Create a new Account ",
                    onClick: () {
                      //                    FocusScope.of(context).unfocus();
                      Get.to(SignUp_Screen());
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

  Widget customCheckbox() {
    return Obx(() =>
        InkWell(
          onTap: controller.toggleCheckbox,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              border: Border.all(color: App_colors.orange, width: 2),
              borderRadius: BorderRadius.circular(5),
              color: controller.isChecked.value
                  ? App_colors.orange
                  : Colors.transparent,
            ),
            child: controller.isChecked.value
                ? Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
        ));
  }
}
